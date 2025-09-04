// lib/providers/products_provider.dart
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/sample_data.dart';

enum SortOption {
  bestSelling,
  alphabeticalAZ,
  alphabeticalZA,
  priceLowToHigh,
  priceHighToLow,
  oldToNew,
  newToOld,
}

class ProductsProvider with ChangeNotifier {
  List<Product> _allProducts = SampleData.products;
  List<Product> _filteredProducts = SampleData.products;
  String _searchQuery = '';
  String _selectedCategory = '';
  SortOption _sortOption = SortOption.bestSelling;
  double _minPrice = 0;
  double _maxPrice = 1000;
  Set<int> _compareItems = {};
  bool _isLoading = false;

  List<Product> get products => _filteredProducts;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  SortOption get sortOption => _sortOption;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  Set<int> get compareItems => _compareItems;
  bool get isLoading => _isLoading;

  void searchProducts(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void setSortOption(SortOption option) {
    _sortOption = option;
    _applyFilters();
  }

  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = '';
    _sortOption = SortOption.bestSelling;
    _minPrice = 0;
    _maxPrice = 1000;
    _applyFilters();
  }

  void _applyFilters() {
    _isLoading = true;
    notifyListeners();

    List<Product> result = List.from(_allProducts);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      result = result
          .where((product) =>
              product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              (product.nameArabic?.contains(_searchQuery) ?? false))
          .toList();
    }

    // Apply category filter
    if (_selectedCategory.isNotEmpty) {
      result = result
          .where((product) => product.category == _selectedCategory)
          .toList();
    }

    // Apply price filter
    result = result
        .where((product) =>
            product.price >= _minPrice && product.price <= _maxPrice)
        .toList();

    // Apply sorting
    switch (_sortOption) {
      case SortOption.alphabeticalAZ:
        result.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortOption.alphabeticalZA:
        result.sort((a, b) => b.name.compareTo(a.name));
        break;
      case SortOption.priceLowToHigh:
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighToLow:
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.oldToNew:
        result.sort((a, b) => a.id.compareTo(b.id));
        break;
      case SortOption.newToOld:
        result.sort((a, b) => b.id.compareTo(a.id));
        break;
      case SortOption.bestSelling:
      default:
        // Keep original order for best selling
        break;
    }

    _filteredProducts = result;
    _isLoading = false;
    notifyListeners();
  }

  void toggleCompare(int productId) {
    if (_compareItems.contains(productId)) {
      _compareItems.remove(productId);
    } else {
      _compareItems.add(productId);
    }
    notifyListeners();
  }

  void clearCompare() {
    _compareItems.clear();
    notifyListeners();
  }

  Product? getProductById(int id) {
    try {
      return _allProducts.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Product> getRecommendedProducts(int currentProductId) {
    return _allProducts
        .where((product) => product.id != currentProductId)
        .take(4)
        .toList();
  }
}
