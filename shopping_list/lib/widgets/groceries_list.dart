import 'package:flutter/material.dart';
import 'package:shopping_list/data/dummy_items.dart';
import 'package:shopping_list/widgets/new_items.dart';

class GroceriesList extends StatefulWidget {
  const GroceriesList({super.key});

  @override
  State<GroceriesList> createState() => _GroceriesListState();
}

class _GroceriesListState extends State<GroceriesList> {
  void _addNewItem() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => const NewItems(),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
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
      body: ListView.builder(
        itemCount: groceryItems.length,
        itemBuilder: (ctx, index) {
          final item = groceryItems[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: item.category.color,
              child: Text(item.quantity.toString(), style: TextStyle(color: Colors.black),),
            ),
            title: Text(item.name),
            subtitle: Text(item.category.title),
          );
        },
      ),
    );
  }
}