// lib/models/cart_item.dart
import 'package:shopping_2k/models/product.dart';

class CartItem {
  final int productId;
  final Product product;
  int quantity;
  final DateTime addedAt;

  CartItem({
    required this.productId,
    required this.product,
    required this.quantity,
    required this.addedAt,
  });

  double get subtotal => product.price * quantity;
}
