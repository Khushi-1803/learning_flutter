
import 'package:flutter/material.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/widgets/new_items.dart';
import 'package:shopping_list/services/shopping_service.dart';

class GroceriesList extends StatefulWidget {
  const GroceriesList({super.key});

  @override
  State<GroceriesList> createState() => _GroceriesListState();
}

class _GroceriesListState extends State<GroceriesList> {
  final List<GroceryItem> _groceryItems = [];

  var _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  // GET: Load items from MongoDB
  Future<void> _loadItems() async {
    try {
      final items = await ShoppingService.fetchItems();

      if (!mounted) return;

      setState(() {
        _groceryItems
          ..clear()
          ..addAll(items);
        _isLoading = false;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _error = 'Could not load items. Please try again.';
      });
    }
  }

  // Open NewItems screen and receive saved item
  Future<void> _addNewItem() async {
    final newItem = await Navigator.of(context).push<GroceryItem>(
      MaterialPageRoute(
        builder: (ctx) => const NewItems(),
      ),
    );

    if (!mounted || newItem == null) return;

    setState(() {
      _groceryItems.add(newItem);
    });
  }

  // DELETE: Delete item from MongoDB
  Future<bool> _deleteItem(GroceryItem item) async {
    try {
      await ShoppingService.deleteItem(item.id);
      return true;
    } catch (error) {
      if (!mounted) return false;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not delete item. Please try again.'),
        ),
      );

      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (_isLoading) {
      content = const Center(
        child: CircularProgressIndicator(),
      );
    } else if (_error != null) {
      content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadItems,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    } else if (_groceryItems.isEmpty) {
      content = const Center(
        child: Text('No items added yet.'),
      );
    } else {
      content = ListView.builder(
        itemCount: _groceryItems.length,
        itemBuilder: (ctx, index) {
          final item = _groceryItems[index];

          return Dismissible(
            key: ValueKey(item.id),

            confirmDismiss: (direction) async {
              return await _deleteItem(item);
            },

            onDismissed: (direction) {
              setState(() {
                _groceryItems.removeWhere(
                  (groceryItem) => groceryItem.id == item.id,
                );
              });
            },

            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item.category.color,
                child: Text(
                  item.quantity.toString(),
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                ),
              ),
              title: Text(item.name),
              subtitle: Text(item.category.title),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Groceries List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addNewItem,
          ),
        ],
      ),
      body: content,
    );
  }
}
