import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import 'item_list_view.dart';
import '../pages/item_detail_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isGrid = false;
  List<Map<String, dynamic>> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchClothingItems();
  }

  Future<void> _fetchClothingItems() async {
    final service = SupabaseService();
    final items = await service.fetchClothingItems();

    setState(() {
      _items = items;
      _loading = false;
    });
  }

  void _openDetailPage(Map<String, dynamic> item, List<String> images) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ItemDetailPage(
          name: item['item_name'] ?? 'No Name',
          description: item['description'] ?? '',
          images: images,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () {
              setState(() => _isGrid = !_isGrid);
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: ItemListView(
                items: _items,
                isGrid: _isGrid,
                onTap: _openDetailPage,
              ),
            ),
    );
  }
}
