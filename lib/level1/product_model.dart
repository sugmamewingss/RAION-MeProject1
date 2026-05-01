/// Data model for a product displayed on the home and detail screens.
class Product {
  final String title;
  final String description;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  bool isFavorite;

  Product({
    required this.title,
    required this.description,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    this.isFavorite = false,
  });
}
