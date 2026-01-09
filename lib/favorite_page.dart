import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("No favorites yet",
          style: TextStyle(fontSize: 18)),
    );
  }
}
