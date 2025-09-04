// lib/widgets/common/product_card.dart
import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool showCompareCheckbox;
  final VoidCallback? onAddToCart;
  final VoidCallback? onTap;
  final bool isComparing;
  final VoidCallback? onCompareToggle;

  const ProductCard({
    Key? key,
    required this.product,
    this.showCompareCheckbox = false,
    this.onAddToCart,
    this.onTap,
    this.isComparing = false,
    this.onCompareToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image with Compare Checkbox
            Stack(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(8)),
                    color: AppColors.lightGrey,
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(8)),
                    child: Image.asset(
                      product.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.lightGrey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.image,
                                  size: 40, color: AppColors.grey),
                              SizedBox(height: 4),
                              Text(
                                "Image not found",
                                style: TextStyle(
                                    color: AppColors.grey, fontSize: 10),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                if (showCompareCheckbox)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Checkbox(
                        value: isComparing,
                        onChanged: (value) => onCompareToggle?.call(),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ),
                if (!product.inStock)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(8)),
                      ),
                      child: Center(
                        child: Text(
                          "Out of Stock",
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Product Info
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTextStyles.productName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (product.nameArabic != null) ...[
                      SizedBox(height: 4),
                      Text(
                        product.nameArabic!,
                        style: AppTextStyles.productNameArabic,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    SizedBox(height: 8),
                    Text(
                      "${product.currency} ${product.price.toStringAsFixed(2)}",
                      style: AppTextStyles.price,
                    ),
                    if (product.isBackordered) ...[
                      SizedBox(height: 4),
                      Text(
                        "Backordered",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.orange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    Spacer(),

                    // Add to Cart Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: product.inStock ? onAddToCart : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.buttonGreen,
                          disabledBackgroundColor: AppColors.grey,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 8),
                        ),
                        child: Text(
                          "Cart",
                          style: AppTextStyles.button.copyWith(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
