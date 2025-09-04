// lib/screens/home/categories_screen.dart
import 'package:flutter/material.dart';
import '../../data/sample_data.dart';
import '../../models/category.dart';
import '../../widgets/common/support_section.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../products/product_list_screen.dart';
import 'wholesale_screen.dart';

class CategoriesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Main Categories
          ...SampleData.mainCategories
              .map((category) => _buildCategorySection(context, category))
              .toList(),

          // Wholesale Section
          _buildWholesaleSection(context),

          // Support Section
          SupportSection(),
          SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildCategorySection(BuildContext context, Category category) {
    return Container(
      margin: EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  category.name,
                  style: AppTextStyles.sectionTitle,
                ),
                if (category.subcategories != null &&
                    category.subcategories!.length > 4)
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductListScreen(
                            category: category.name.toLowerCase(),
                            title: category.name,
                          ),
                        ),
                      );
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
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: (category.subcategories?.length ?? 0).clamp(0, 4),
              itemBuilder: (context, index) {
                final subcategory = category.subcategories![index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductListScreen(
                          category: category.name.toLowerCase(),
                          title: subcategory.name,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 80,
                    margin: EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: AppColors.primaryBlue.withOpacity(0.2),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              _getCategoryIcon(subcategory.name),
                              color: AppColors.primaryBlue,
                              size: 28,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          subcategory.name,
                          style: AppTextStyles.categoryName,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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

  Widget _buildWholesaleSection(BuildContext context) {
    return Container(
      color: AppColors.wholesaleGreen,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Wholesale",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WholesaleScreen()),
                  );
                },
                child: Text(
                  "View all",
                  style: TextStyle(color: AppColors.white),
                ),
              ),
            ],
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
            itemCount: 8, // Show first 8 wholesale categories
            itemBuilder: (context, index) {
              final category = SampleData.wholesaleCategories[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductListScreen(
                        category: "wholesale",
                        title: category.name,
                      ),
                    ),
                  );
                },
                child: Column(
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
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'bread & rolls':
        return Icons.bakery_dining;
      case 'soft drinks':
        return Icons.local_drink;
      case 'personal care':
        return Icons.face;
      case 'baby care':
        return Icons.child_care;
      case 'pet care':
        return Icons.pets;
      case 'toys':
        return Icons.toys;
      default:
        return Icons.category;
    }
  }
}
