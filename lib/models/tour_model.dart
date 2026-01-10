class Tour {
  final String name;
  final String location;
  final String category;
  final String price;
  final String image;
  bool isFavorite;

  Tour({
    required this.name,
    required this.location,
    required this.category,
    required this.price,
    required this.image,
    this.isFavorite = false,
  });
}
