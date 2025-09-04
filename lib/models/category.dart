// lib/models/category.dart
class Category {
  final int id;
  final String name;
  final String? nameArabic;
  final String image;
  final List<SubCategory>? subcategories;

  Category({
    required this.id,
    required this.name,
    this.nameArabic,
    required this.image,
    this.subcategories,
  });
}

class SubCategory {
  final int id;
  final String name;
  final String? nameArabic;
  final String image;

  SubCategory({
    required this.id,
    required this.name,
    this.nameArabic,
    required this.image,
  });
}
