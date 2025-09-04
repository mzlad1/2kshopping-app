// lib/screens/home/wholesale_screen.dart
import 'package:flutter/material.dart';
import '../../data/sample_data.dart';
import '../../widgets/common/support_section.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../products/product_list_screen.dart';

class WholesaleScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: Text("Wholesale", style: AppTextStyles.headerTitle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    "Wholesale",
                    style: AppTextStyles.pageTitle,
                  ),
                  SizedBox(height: 24),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: SampleData.wholesaleCategories.length,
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
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: AppColors.wholesaleGreen,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.business,
                                  color: AppColors.wholesaleGreen,
                                  size: 28,
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              category.name.replaceAll(" Wholesale", ""),
                              style: AppTextStyles.categoryName,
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
            ),
            SupportSection(),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
