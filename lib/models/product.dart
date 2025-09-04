// lib/models/product.dart
class Product {
  final int id;
  final String name;
  final String? nameArabic;
  final double price;
  final String currency;
  final String image;
  final String category;
  final String store;
  final bool inStock;
  final bool isBackordered;
  final String? stockMessage;
  final String? description;
  final bool pickupAvailable;
  final String? pickupLocation;
  final String? pickupTime;

  Product({
    required this.id,
    required this.name,
    this.nameArabic,
    required this.price,
    required this.currency,
    required this.image,
    required this.category,
    required this.store,
    this.inStock = true,
    this.isBackordered = false,
    this.stockMessage,
    this.description,
    this.pickupAvailable = false,
    this.pickupLocation,
    this.pickupTime,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      nameArabic: json['nameArabic'],
      price: json['price'].toDouble(),
      currency: json['currency'],
      image: json['image'],
      category: json['category'],
      store: json['store'],
      inStock: json['inStock'] ?? true,
      isBackordered: json['isBackordered'] ?? false,
      stockMessage: json['stockMessage'],
      description: json['description'],
      pickupAvailable: json['pickupAvailable'] ?? false,
      pickupLocation: json['pickupLocation'],
      pickupTime: json['pickupTime'],
    );
  }
}
