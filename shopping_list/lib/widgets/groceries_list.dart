import 'package:flutter/material.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/widgets/new_items.dart';

class GroceriesList extends StatefulWidget {
  const GroceriesList({super.key});

  @override
  State<GroceriesList> createState() => _GroceriesListState();
}

class _GroceriesListState extends State<GroceriesList> {
  final List<GroceryItem> _groceryItems = [];

  Future<void> _addNewItem() async {
    final newItem = await Navigator.of(
      context,
    ).push<GroceryItem>(MaterialPageRoute(builder: (ctx) => const NewItems()));

    if (!mounted || newItem == null) {
      return;
    }

    setState(() {
      _groceryItems.add(newItem);
    });
  }
 
@override
Widget build(BuildContext context) {
  Widget content = const Center(
    child: Text('No items added yet.'),
  );

  if (_groceryItems.isNotEmpty) {
    content = ListView.builder(
      itemCount: _groceryItems.length,
      itemBuilder: (ctx, index) {
        final item = _groceryItems[index];

        return Dismissible(
          key: ValueKey(item.id),

          onDismissed: (direction) {
            setState(() {
              _groceryItems.removeAt(index);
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