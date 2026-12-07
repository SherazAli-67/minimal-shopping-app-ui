class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final double originalPrice;
  final String imagePath;
  final String description;
  final bool isFavorite;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.imagePath,
    required this.description,
    this.isFavorite = false,
  });
}
