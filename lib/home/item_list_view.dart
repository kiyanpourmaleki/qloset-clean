import 'package:flutter/material.dart';
import 'item_card.dart';

class ItemListView extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final bool isGrid;
  final void Function(Map<String, dynamic>, List<String>) onTap;

  const ItemListView({
    super.key,
    required this.items,
    required this.isGrid,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return isGrid
        ? GridView.builder(
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return ItemCard(item: item, onTap: onTap, isGrid: true);
            },
          )
        : ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              return ItemCard(item: item, onTap: onTap, isGrid: false);
            },
          );
  }
}
