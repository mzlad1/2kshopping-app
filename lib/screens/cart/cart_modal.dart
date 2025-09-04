// lib/screens/cart/cart_modal.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import '../../models/cart_item.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/forms/quantity_selector.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import 'cart_screen.dart';

class CartModal extends StatelessWidget {
  static void show(BuildContext context) {
    showMaterialModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CartModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        if (cart.isEmpty) {
          return _buildEmptyCart(context);
        }

        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            children: [
              // Header
              _buildHeader(context),

              // Products List
              Expanded(
                child: _buildProductsList(cart),
              ),

              // Order Summary
              _buildOrderSummary(context, cart),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.lightGrey)),
      ),
      child: Row(
        children: [
          Text(
            "Your cart",
            style: AppTextStyles.sectionTitle,
          ),
          Spacer(),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            child: Text(
              "View cart",
              style: TextStyle(color: AppColors.primaryBlue),
            ),
          ),
          IconButton(
            icon: Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsList(CartProvider cart) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          "Products (${cart.itemCount})",
          style: AppTextStyles.sectionTitle,
        ),
        SizedBox(height: 12),
        ...cart.items.map((item) => _buildCartItem(item, cart)).toList(),
      ],
    );
  }

  Widget _buildCartItem(CartItem item, CartProvider cart) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lightGrey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Product Image
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                item.product.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.image, color: AppColors.grey);
                },
              ),
            ),
          ),
          SizedBox(width: 12),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: AppTextStyles.productName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  "${item.product.currency} ${item.product.price.toStringAsFixed(2)}",
                  style: AppTextStyles.price,
                ),
                if (item.product.stockMessage != null) ...[
                  SizedBox(height: 4),
                  Text(
                    item.product.stockMessage!,
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 12,
                    ),
                  ),
                ],
                SizedBox(height: 8),
                Text(
                  "Subtotal: ${item.product.currency} ${item.subtotal.toStringAsFixed(2)}",
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Quantity Controls
          Column(
            children: [
              QuantitySelector(
                quantity: item.quantity,
                width: 100,
                onIncrement: () => cart.incrementQuantity(item.productId),
                onDecrement: () => cart.decrementQuantity(item.productId),
              ),
              SizedBox(height: 8),
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red, size: 20),
                onPressed: () => cart.removeItem(item.productId),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartProvider cart) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        border: Border(top: BorderSide(color: AppColors.grey.withOpacity(0.3))),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Subtotal:",
                  style: AppTextStyles.sectionTitle,
                ),
                Text(
                  "AED ${cart.subtotal.toStringAsFixed(2)}",
                  style: AppTextStyles.price.copyWith(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              "Add order note",
              style: TextStyle(color: AppColors.grey),
            ),
            SizedBox(height: 4),
            Text(
              "Taxes, discounts and shipping calculated at checkout",
              style: TextStyle(color: AppColors.grey, fontSize: 12),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Navigate to checkout
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Proceeding to checkout...")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonGreen,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart, color: AppColors.white, size: 20),
                    SizedBox(width: 8),
                    Text("Checkout", style: AppTextStyles.button),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 64,
            color: AppColors.grey,
          ),
          SizedBox(height: 16),
          Text(
            "Your cart is empty",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 8),
          Text(
            "Start shopping to add items to your cart",
            style: TextStyle(color: AppColors.grey),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
            ),
            child: Text("Continue Shopping", style: AppTextStyles.button),
          ),
        ],
      ),
    );
  }
}
