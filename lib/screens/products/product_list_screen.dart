// lib/screens/products/product_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/common/product_card.dart';
import '../../widgets/forms/filter_dropdown.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../providers/cart_provider.dart';
import '../../providers/products_provider.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatefulWidget {
  final String category;
  final String title;

  const ProductListScreen({
    Key? key,
    required this.category,
    required this.title,
  }) : super(key: key);

  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductsProvider>(context, listen: false)
          .filterByCategory(widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: Text(widget.title, style: AppTextStyles.headerTitle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<ProductsProvider>(
        builder: (context, productsProvider, child) {
          return Column(
            children: [
              // Filter Controls
              _buildFilterControls(productsProvider),

              // Products Grid
              Expanded(
                child: productsProvider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : productsProvider.products.isEmpty
                        ? _buildEmptyState()
                        : GridView.builder(
                            padding: EdgeInsets.all(16),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.7,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                            itemCount: productsProvider.products.length,
                            itemBuilder: (context, index) {
                              final product = productsProvider.products[index];
                              return ProductCard(
                                product: product,
                                showCompareCheckbox: true,
                                isComparing: productsProvider.compareItems
                                    .contains(product.id),
                                onCompareToggle: () {
                                  productsProvider.toggleCompare(product.id);
                                },
                                onAddToCart: () {
                                  Provider.of<CartProvider>(context,
                                          listen: false)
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
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
      bottomSheet: Consumer<ProductsProvider>(
        builder: (context, productsProvider, child) {
          if (productsProvider.compareItems.isEmpty) return SizedBox.shrink();

          return Container(
            padding: EdgeInsets.all(16),
            color: AppColors.primaryBlue,
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "${productsProvider.compareItems.length} items selected for comparison",
                      style: TextStyle(color: AppColors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Handle comparison
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("Comparison feature coming soon!")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primaryBlue,
                    ),
                    child: Text("Compare"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterControls(ProductsProvider productsProvider) {
    return Container(
      padding: EdgeInsets.all(16),
      color: AppColors.white,
      child: Row(
        children: [
          Expanded(
            child: FilterDropdown(
              title: "Sort by",
              backgroundColor: AppColors.buttonGreen,
              textColor: AppColors.white,
              items: [
                "Best selling",
                "Alphabetically, A-Z",
                "Alphabetically, Z-A",
                "Price: Low to High",
                "Price: High to Low",
                "Old to New",
                "New to Old",
              ],
              selectedItem: _getSortOptionName(productsProvider.sortOption),
              onItemSelected: (item) {
                _handleSortSelection(productsProvider, item);
              },
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: FilterDropdown(
              title: "Price",
              backgroundColor: AppColors.white,
              textColor: AppColors.textDark,
              borderColor: AppColors.grey,
              items: [
                "All Prices",
                "Under 10 AED",
                "10 - 50 AED",
                "50 - 100 AED",
                "Above 100 AED",
              ],
              onItemSelected: (item) {
                _handlePriceSelection(productsProvider, item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: 64,
            color: AppColors.grey,
          ),
          SizedBox(height: 16),
          Text(
            "No products found",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 8),
          Text(
            "Try adjusting your filters",
            style: TextStyle(color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  String _getSortOptionName(SortOption option) {
    switch (option) {
      case SortOption.alphabeticalAZ:
        return "Alphabetically, A-Z";
      case SortOption.alphabeticalZA:
        return "Alphabetically, Z-A";
      case SortOption.priceLowToHigh:
        return "Price: Low to High";
      case SortOption.priceHighToLow:
        return "Price: High to Low";
      case SortOption.oldToNew:
        return "Old to New";
      case SortOption.newToOld:
        return "New to Old";
      default:
        return "Best selling";
    }
  }

  void _handleSortSelection(ProductsProvider provider, String item) {
    SortOption option;
    switch (item) {
      case "Alphabetically, A-Z":
        option = SortOption.alphabeticalAZ;
        break;
      case "Alphabetically, Z-A":
        option = SortOption.alphabeticalZA;
        break;
      case "Price: Low to High":
        option = SortOption.priceLowToHigh;
        break;
      case "Price: High to Low":
        option = SortOption.priceHighToLow;
        break;
      case "Old to New":
        option = SortOption.oldToNew;
        break;
      case "New to Old":
        option = SortOption.newToOld;
        break;
      default:
        option = SortOption.bestSelling;
        break;
    }
    provider.setSortOption(option);
  }

  void _handlePriceSelection(ProductsProvider provider, String item) {
    switch (item) {
      case "Under 10 AED":
        provider.setPriceRange(0, 10);
        break;
      case "10 - 50 AED":
        provider.setPriceRange(10, 50);
        break;
      case "50 - 100 AED":
        provider.setPriceRange(50, 100);
        break;
      case "Above 100 AED":
        provider.setPriceRange(100, 10000);
        break;
      default:
        provider.setPriceRange(0, 10000);
        break;
    }
  }
}
