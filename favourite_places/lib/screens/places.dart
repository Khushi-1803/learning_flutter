import 'package:flutter/material.dart';
import 'package:favourite_places/widgets/places_list.dart';

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Places'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add),
            color: Colors.white,
            iconSize: 28,
            tooltip: 'Add a new place',
          ),
        ],
      ),
      body: const PlacesListScreen(places: []),
    );
  }
}
