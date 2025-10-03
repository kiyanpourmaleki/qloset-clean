import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final _client = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchClothingItems({int limit = 30}) async {
    final response = await _client
        .from('clothing_items_with_images')
        .select()
        .limit(limit);

    return List<Map<String, dynamic>>.from(response);
  }
}
