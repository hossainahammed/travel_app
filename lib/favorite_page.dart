import 'package:flutter/material.dart';
import '../data/tour_data.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    final favorites = tourList.where((t) => t.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet "))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final tour = favorites[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(tour.image),
            ),
            title: Text(tour.name),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  tour.isFavorite = false;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
