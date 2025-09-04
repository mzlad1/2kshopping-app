// lib/screens/products/product_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../widgets/common/product_card.dart';
import '../../widgets/common/support_section.dart';
import '../../widgets/forms/quantity_selector.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../providers/cart_provider.dart';
import '../../providers/products_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: Text("Product Details", style: AppTextStyles.headerTitle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb Navigation
            _buildBreadcrumb(),

            // Product Image
            _buildProductImage(),

            // Product Information
            _buildProductInfo(),

            // Quantity and Purchase Controls
            _buildPurchaseControls(),

            // Pickup Information
            if (widget.product.pickupAvailable) _buildPickupInfo(),

            // You May Also Like
            _buildRecommendations(),

            // Support Section
            SupportSection(),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildBreadcrumb() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Text("Home", style: TextStyle(color: AppColors.primaryBlue)),
          Icon(Icons.chevron_right, color: AppColors.grey, size: 16),
          Text("Bread & Rolls", style: TextStyle(color: AppColors.primaryBlue)),
          Icon(Icons.chevron_right, color: AppColors.grey, size: 16),
          Expanded(
            child: Text(
              widget.product.name,
              style: TextStyle(color: AppColors.textDark),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: 300,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.product.image,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.lightGrey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image, size: 64, color: AppColors.grey),
                      SizedBox(height: 8),
                      Text(
                        "Image not available",
                        style: TextStyle(color: AppColors.grey),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.zoom_in,
                color: AppColors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfo() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.product.name,
            style: AppTextStyles.pageTitle,
          ),
          if (widget.product.nameArabic != null) ...[
            SizedBox(height: 8),
            Text(
              widget.product.nameArabic!,
              style: AppTextStyles.productNameArabic.copyWith(fontSize: 16),
            ),
          ],
          SizedBox(height: 16),
          Text(
            "${widget.product.currency} ${widget.product.price.toStringAsFixed(2)}",
            style: AppTextStyles.price.copyWith(fontSize: 24),
          ),
          if (widget.product.description != null) ...[
            SizedBox(height: 16),
            Text(
              widget.product.description!,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
          if (widget.product.stockMessage != null) ...[
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.product.stockMessage!,
                      style: TextStyle(color: Colors.orange[800]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPurchaseControls() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Quantity:",
                style: AppTextStyles.sectionTitle,
              ),
              SizedBox(width: 16),
              QuantitySelector(
                quantity: _quantity,
                onIncrement: () {
                  setState(() {
                    _quantity++;
                  });
                },
                onDecrement: () {
                  if (_quantity > 1) {
                    setState(() {
                      _quantity--;
                    });
                  }
                },
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.product.inStock
                      ? () {
                          Provider.of<CartProvider>(context, listen: false)
                              .addItem(widget.product, quantity: _quantity);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Added to cart")),
                          );
                        }
                      : null,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.buttonGreen),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Add to cart",
                    style: TextStyle(
                      color: AppColors.buttonGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.product.inStock
                      ? () {
                          Provider.of<CartProvider>(context, listen: false)
                              .addItem(widget.product, quantity: _quantity);
                          // Navigate to checkout
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text("Redirecting to checkout...")),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonGreen,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Buy it now",
                    style: AppTextStyles.button,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPickupInfo() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.buttonGreen.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.buttonGreen, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Pickup available at ${widget.product.pickupLocation}",
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (widget.product.pickupTime != null) ...[
            SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.only(left: 28),
              child: Text(
                widget.product.pickupTime!,
                style: TextStyle(color: AppColors.grey),
              ),
            ),
          ],
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.only(left: 28),
            child: GestureDetector(
              onTap: () {
                _showStoreInfoModal();
              },
              child: Text(
                "View store information",
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendations() {
    return Consumer<ProductsProvider>(
      builder: (context, productsProvider, child) {
        final recommendations =
            productsProvider.getRecommendedProducts(widget.product.id);

        if (recommendations.isEmpty) return SizedBox.shrink();

        return Container(
          margin: EdgeInsets.symmetric(vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "You may also like",
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              SizedBox(height: 12),
              Container(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: recommendations.length,
                  itemBuilder: (context, index) {
                    final product = recommendations[index];
                    return Container(
                      width: 160,
                      margin: EdgeInsets.only(right: 12),
                      child: ProductCard(
                        product: product,
                        onAddToCart: () {
                          Provider.of<CartProvider>(context, listen: false)
                              .addItem(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Added to cart")),
                          );
                        },
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailScreen(product: product),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showStoreInfoModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Store Information",
              style: AppTextStyles.pageTitle,
            ),
            SizedBox(height: 16),
            Text(
              widget.product.store,
              style: AppTextStyles.sectionTitle,
            ),
            SizedBox(height: 8),
            Text(
              widget.product.pickupLocation ?? "Location not available",
              style: TextStyle(color: AppColors.grey),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.access_time, color: AppColors.primaryBlue, size: 20),
                SizedBox(width: 8),
                Text(
                  widget.product.pickupTime ?? "Pickup time not available",
                  style: TextStyle(color: AppColors.textDark),
                ),
              ],
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                ),
                child: Text("Close", style: AppTextStyles.button),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
