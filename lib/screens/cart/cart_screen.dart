// lib/screens/cart/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart_item.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/forms/quantity_selector.dart';
import '../../widgets/common/support_section.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        if (cart.isEmpty) {
          return _buildEmptyCart(context);
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cart Title
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Your cart",
                  style: AppTextStyles.pageTitle,
                ),
              ),

              // Cart Items by Store
              ...cart
                  .getItemsByStore()
                  .entries
                  .map((entry) =>
                      _buildStoreSection(entry.key, entry.value, cart))
                  .toList(),

              // You May Also Like
              _buildRecommendations(context),

              // Order Summary
              _buildOrderSummary(context, cart),

              // Support Section
              SupportSection(),
              SizedBox(height: 100),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStoreSection(
      String storeName, List<CartItem> items, CartProvider cart) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            storeName,
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12),
          ...items.map((item) => _buildCartItem(item, cart)).toList(),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, CartProvider cart) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Product Image
              Container(
                width: 80,
                height: 80,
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
                      return Icon(Icons.image, color: AppColors.grey, size: 40);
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
                    if (item.product.nameArabic != null) ...[
                      SizedBox(height: 4),
                      Text(
                        item.product.nameArabic!,
                        style: AppTextStyles.productNameArabic,
                      ),
                    ],
                    SizedBox(height: 8),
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
                  ],
                ),
              ),

              // Quantity Controls
              Column(
                children: [
                  QuantitySelector(
                    quantity: item.quantity,
                    onIncrement: () => cart.incrementQuantity(item.productId),
                    onDecrement: () => cart.decrementQuantity(item.productId),
                  ),
                  SizedBox(height: 8),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => cart.removeItem(item.productId),
                  ),
                ],
              ),
            ],
          ),

          // Subtotal
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Subtotal:",
                style: TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "${item.product.currency} ${item.subtotal.toStringAsFixed(2)}",
                style: AppTextStyles.price,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendations(BuildContext context) {
    // Sample recommendations
    final recommendations = [
      "Al Kasih Mutabal Tahini 150g",
      "Another Product Name",
    ];

    if (recommendations.isEmpty) return SizedBox.shrink();

    return Container(
      margin: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "You may also like...",
                style: AppTextStyles.sectionTitle,
              ),
              Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios, size: 16),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(Icons.arrow_forward_ios, size: 16),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightGrey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Al Kasih Mutabal Tahini 150g",
                        style: AppTextStyles.productName,
                      ),
                      SizedBox(height: 4),
                      Text(
                        "متبل طحينة الكاشح",
                        style: AppTextStyles.productNameArabic,
                      ),
                      SizedBox(height: 4),
                      Text(
                        "AED 4.75",
                        style: AppTextStyles.price,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.shopping_bag_outlined,
                  color: AppColors.primaryBlue,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartProvider cart) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order summary",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 16),

          // Add Order Note
          GestureDetector(
            onTap: () => _showOrderNoteDialog(context, cart),
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.lightGrey),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      cart.orderNote.isEmpty
                          ? "Add order note"
                          : cart.orderNote,
                      style: TextStyle(
                        color: cart.orderNote.isEmpty
                            ? AppColors.grey
                            : AppColors.textDark,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.expand_more,
                    color: AppColors.grey,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 16),

          Text(
            "Taxes, discounts and shipping calculated at checkout",
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 12,
            ),
          ),

          SizedBox(height: 16),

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

          SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Checkout feature coming soon!")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonGreen,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text("Checkout", style: AppTextStyles.button),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: AppColors.grey,
          ),
          SizedBox(height: 24),
          Text(
            "Your cart is empty",
            style: AppTextStyles.pageTitle,
          ),
          SizedBox(height: 12),
          Text(
            "Start shopping to add items to your cart",
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Navigate back to home or categories
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
            child: Text("Start Shopping", style: AppTextStyles.button),
          ),
        ],
      ),
    );
  }

  void _showOrderNoteDialog(BuildContext context, CartProvider cart) {
    TextEditingController controller =
        TextEditingController(text: cart.orderNote);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add Order Note"),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Add any special instructions...",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              cart.setOrderNote(controller.text);
              Navigator.pop(context);
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }
}
