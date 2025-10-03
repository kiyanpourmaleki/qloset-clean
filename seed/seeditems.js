import fs from 'fs';
import path from 'path';
import 'dotenv/config';
import { createClient } from '@supabase/supabase-js';

const supabase = createClient(process.env.SUPABASE_URL, process.env.SUPABASE_SERVICE_ROLE_KEY);

const ITEMS_DIR = './items';

async function seedItems() {
  const folders = fs.readdirSync(ITEMS_DIR);

  for (const folder of folders) {
    const folderPath = path.join(ITEMS_DIR, folder);

    // Read metadata.json
    const metadataPath = path.join(folderPath, 'metadata.json');
    if (!fs.existsSync(metadataPath)) {
      console.warn(`Skipping ${folder}: metadata.json not found`);
      continue;
    }
    const metadata = JSON.parse(fs.readFileSync(metadataPath, 'utf8'));
    const itemName = metadata.name || '';
    const description = metadata.description || '';

    // Insert clothing item
    const { data: itemData, error: itemError } = await supabase
      .from('clothing_items')
      .insert([{ item_name: itemName, description }])
      .select()
      .single();

    if (itemError) {
      console.error(`Error inserting item "${itemName}":`, itemError);
      continue;
    }

    const itemId = itemData.id;
    const imageFiles = fs
      .readdirSync(folderPath)
      .filter((f) => /\.(jpg|jpeg|png|webp)$/i.test(f));

    const uploadedUrls = [];

    for (const file of imageFiles) {
      const filePath = path.join(folderPath, file);
      const fileBuffer = fs.readFileSync(filePath);
      const ext = path.extname(file).toLowerCase().slice(1); // jpg, png, webp
      const contentType = `image/${ext === 'jpg' ? 'jpeg' : ext}`;
      const storagePath = `${itemId}/${file}`; // keep same filename

      // Upload to storage
      const { error: uploadError } = await supabase.storage
        .from('clothing-images')
        .upload(storagePath, fileBuffer, { contentType, upsert: true });

      if (uploadError) {
        console.error(`Error uploading ${file} for ${itemName}:`, uploadError);
        continue;
      }

      // Get public URL
      const { data: publicData, error: urlError } = supabase.storage
        .from('clothing-images')
        .getPublicUrl(storagePath);

      if (urlError) {
        console.error(`Error getting public URL for ${file}:`, urlError);
        continue;
      }

      uploadedUrls.push(publicData.publicUrl);
    }

    // Insert into clothing_images table (id auto-generated)
    if (uploadedUrls.length > 0) {
      const { error: imgError } = await supabase
        .from('clothing_images')
        .insert([{ image_id: itemId, image_urls: uploadedUrls }]);
      if (imgError) console.error(`Error inserting images for ${itemName}:`, imgError);
    }

    console.log(`Seeded item: ${itemName} (${uploadedUrls.length} images)`);
  }
}

seedItems()
  .then(() => console.log('Seeding complete!'))
  .catch((err) => console.error('Seeding failed:', err));