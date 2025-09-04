// lib/models/wholesale_category.dart
class WholesaleCategory {
  final int id;
  final String name;
  final String image;
  final String? description;

  WholesaleCategory({
    required this.id,
    required this.name,
    required this.image,
    this.description,
  });
}
