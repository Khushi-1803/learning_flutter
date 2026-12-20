
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

import 'api_config.dart';
import '../models/grocery_item.dart';
import '../models/category.dart';

class ShoppingService {
  // GET: Fetch all shopping list items
  static Future<List<GroceryItem>> fetchItems() async {
    final url = Uri.parse(ApiConfig.shoppingListUrl);

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load shopping items.');
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data.map((item) {
      return _fromJson(Map<String, dynamic>.from(item));
    }).toList();
  }

  // POST: Add a new shopping list item
  static Future<GroceryItem> addItem(GroceryItem item) async {
  final url = Uri.parse(ApiConfig.shoppingListUrl);

  print('POST URL: $url');
  print('SENDING ITEM: ${jsonEncode(_toJson(item))}');

  final response = await http.post(
    url,
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode(_toJson(item)),
  );

  if (response.statusCode != 201) {
    throw Exception('Failed to add shopping item.');
  }

  final data = jsonDecode(response.body);

  return _fromJson(Map<String, dynamic>.from(data));
}
  // DELETE: Delete an item using its custom ID
  static Future<void> deleteItem(String id) async {
    final url = Uri.parse(
      '${ApiConfig.shoppingListUrl}/${Uri.encodeComponent(id)}',
    );

    final response = await http.delete(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to delete shopping item.');
    }
  }

  // Convert Flutter GroceryItem into JSON
  static Map<String, dynamic> _toJson(GroceryItem item) {
   final categoryTitle = item.category.title;

    final colorValue = item.category.color.toARGB32() & 0xFFFFFF;

    final colorHex =
        '#${colorValue.toRadixString(16).padLeft(6, '0')}';

    return {
      'id': item.id,
      'name': item.name,
      'quantity': item.quantity,
      'category': {
        'title': categoryTitle,
        'color': colorHex,
      },
    };
  }

  // Convert JSON into Flutter GroceryItem
  static GroceryItem _fromJson(Map<String, dynamic> json) {
    final categoryData =
        Map<String, dynamic>.from(json['category']);

    final colorHex = categoryData['color'].toString()
        .replaceFirst('#', '');

    final colorValue = int.parse(colorHex, radix: 16);

    return GroceryItem(
      id: json['id'].toString(),
      name: json['name'].toString(),
      quantity: (json['quantity'] as num).toInt(),
      category: Category(
        title: categoryData['title'].toString(),
        color: Color(0xFF000000 | colorValue),
      ),
    );
  }
}
