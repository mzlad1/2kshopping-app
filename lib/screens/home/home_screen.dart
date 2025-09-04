// lib/screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../data/sample_data.dart';
import '../../widgets/common/product_card.dart';
import '../../widgets/common/support_section.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../providers/cart_provider.dart';
import '../products/product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Promotional Banners
          _buildPromoBanners(),
          SizedBox(height: 16),

          // Top Categories Grid
          _buildTopCategories(),
          SizedBox(height: 24),

          // Best Selling Section
          _buildBestSelling(context),
          SizedBox(height: 24),

          // Summer Offers
          _buildSummerOffers(),
          SizedBox(height: 24),

          // Category Sections
          _buildCategorySections(context),
          SizedBox(height: 24),

          // Wholesale Section
          _buildWholesaleSection(),
          SizedBox(height: 24),

          // Special Offers
          _buildSpecialOffers(),
          SizedBox(height: 24),

          // App Download Section
          _buildAppDownload(),
          SizedBox(height: 16),

          // Support Section
          SupportSection(),
          SizedBox(height: 100), // Extra space for floating elements
        ],
      ),
    );
  }

  Widget _buildPromoBanners() {
    return Container(
      height: 160,
      child: CarouselSlider(
        options: CarouselOptions(
          height: 160,
          autoPlay: true,
          enlargeCenterPage: true,
          viewportFraction: 0.9,
        ),
        items: SampleData.promoBanners.map((banner) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: banner.backgroundColor ?? AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 16,
                  top: 16,
                  bottom: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (banner.subtitle != null)
                        Text(
                          banner.subtitle!,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                          ),
                        ),
                      Text(
                        banner.title,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (banner.price != null)
                        Text(
                          banner.price!,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTopCategories() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Top categories", style: AppTextStyles.sectionTitle),
          SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: SampleData.topCategories.length,
            itemBuilder: (context, index) {
              final category = SampleData.topCategories[index];
              return Column(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.category,
                        color: AppColors.primaryBlue,
                        size: 24,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    category.name,
                    style: AppTextStyles.categoryName,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBestSelling(BuildContext context) {
    final bestSellingProducts = SampleData.getBestSellingProducts();

    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Best selling", style: AppTextStyles.sectionTitle),
                TextButton(
                  onPressed: () {
                    // Navigate to all best selling products
                  },
                  child: Text(
                    "View all",
                    style: TextStyle(color: AppColors.primaryBlue),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Container(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: bestSellingProducts.length,
              itemBuilder: (context, index) {
                final product = bestSellingProducts[index];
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
                      Navigator.push(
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
  }

  Widget _buildSummerOffers() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text("Summer is here!", style: AppTextStyles.sectionTitle),
          ),
          SizedBox(height: 12),
          Container(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: SampleData.summerOffers.length,
              itemBuilder: (context, index) {
                final offer = SampleData.summerOffers[index];
                return Container(
                  width: 200,
                  margin: EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: offer.backgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offer.title,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (offer.subtitle != null) ...[
                          SizedBox(height: 4),
                          Text(
                            offer.subtitle!,
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                        Spacer(),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.white,
                            foregroundColor: offer.backgroundColor,
                            padding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                          ),
                          child: Text(
                            "Shop now",
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySections(BuildContext context) {
    return Column(
      children: SampleData.mainCategories.map((category) {
        return Container(
          margin: EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  category.name.toUpperCase(),
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              SizedBox(height: 12),
              Container(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: category.subcategories?.length ?? 0,
                  itemBuilder: (context, index) {
                    final subcategory = category.subcategories![index];
                    return Container(
                      width: 80,
                      margin: EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.fastfood,
                                color: AppColors.primaryBlue,
                                size: 24,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            subcategory.name,
                            style: TextStyle(fontSize: 10),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWholesaleSection() {
    return Container(
      color: AppColors.wholesaleGreen,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            "Wholesale",
            style: TextStyle(
              color: AppColors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: 16,
            itemBuilder: (context, index) {
              final categories = SampleData.wholesaleCategories;
              final category = categories[index % categories.length];

              return Column(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.business,
                        color: AppColors.wholesaleGreen,
                        size: 24,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    category.name.replaceAll(" Wholesale", ""),
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialOffers() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Special Offers", style: AppTextStyles.sectionTitle),
          SizedBox(height: 12),
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      "Exclusive App!",
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Al Shahin Kattu Basmati Rice",
                    style: AppTextStyles.sectionTitle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppDownload() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text("Download Our App", style: AppTextStyles.sectionTitle),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.android, color: AppColors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "Google Play",
                      style: TextStyle(color: AppColors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16),
              Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.apple, color: AppColors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "App Store",
                      style: TextStyle(color: AppColors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
