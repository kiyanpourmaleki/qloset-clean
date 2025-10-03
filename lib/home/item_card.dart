import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final void Function(Map<String, dynamic>, List<String>) onTap;
  final bool isGrid;

  const ItemCard({super.key, required this.item, required this.onTap, required this.isGrid});

  List<String> _extractImages(Map<String, dynamic> item) {
    final imagesNested = item['images'] as List<dynamic>? ?? [];
    if (imagesNested.isEmpty) return [];
    return imagesNested.expand((e) => (e as List<dynamic>).map((x) => x.toString())).toList();
  }

  @override
  Widget build(BuildContext context) {
    final images = _extractImages(item);
    final firstImage = images.isNotEmpty ? images[0] : null;

    return GestureDetector(
      onTap: () => onTap(item, images),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            if (firstImage != null)
              Positioned.fill(
                child: Image.network(firstImage, fit: isGrid ? BoxFit.cover : BoxFit.cover),
              ),
            Container(
              height: 500,
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                ),
              ),
              child: Text(
                item['item_name'] ?? 'No Name',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isGrid ? 16 : 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
