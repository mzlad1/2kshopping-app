// lib/data/sample_data.dart
import '../models/product.dart';
import '../models/category.dart';
import '../models/banner.dart';
import '../models/wholesale_category.dart';
import '../models/user.dart';
import 'package:flutter/material.dart';

class SampleData {
  // Sample Products
  static List<Product> products = [
    Product(
      id: 1,
      name: "AL kasih eggplant Mutabal Creamy 150g x 48Pcs",
      nameArabic: "المتبل الكريمي باذنجان الكاشح",
      price: 153.90,
      currency: "AED",
      image: "assets/images/mutabal.jpg",
      category: "deli",
      store: "Kasih Food Production Co.",
      inStock: true,
      isBackordered: true,
      stockMessage:
          "Product is backordered and will ship as soon as it's back in stock",
      description: "Creamy eggplant mutabal in convenient packaging",
    ),
    Product(
      id: 2,
      name: "Al Farida Boiled Nabatui Cheese 4kg",
      nameArabic: "جبنة نباتية مسلوقة الفريدة",
      price: 189.00,
      currency: "AED",
      image: "assets/images/cheese.jpg",
      category: "dairy",
      store: "SALAMIA FOODSTUFF TRADING",
      inStock: true,
      isBackordered: true,
      stockMessage:
          "Product is backordered and will ship as soon as it's back in stock",
    ),
    Product(
      id: 3,
      name: "Beirut Large Arabic Saj Bread",
      nameArabic: "بيروت خبز صاج كبير",
      price: 6.00,
      currency: "AED",
      image: "assets/images/saj_bread.jpg",
      category: "bakery",
      store: "Beirut Bakery",
      inStock: true,
      pickupAvailable: true,
      pickupLocation: "AJMAN | AL NABULSI HYPERMARKET",
      pickupTime: "Usually ready in 24 hours",
    ),
    Product(
      id: 4,
      name: "Licious Fruit Cheese",
      price: 2.50,
      currency: "AED",
      image: "assets/images/fruit_cheese.jpg",
      category: "dairy",
      store: "Licious Foods",
      inStock: true,
    ),
    Product(
      id: 5,
      name: "Rannoch Chips Popcorn Big",
      price: 1.00,
      currency: "AED",
      image: "assets/images/popcorn.jpg",
      category: "snacks",
      store: "Snack Company",
      inStock: true,
    ),
    Product(
      id: 6,
      name: "Al Farida Boiled Nabatui Cheese 44g",
      nameArabic: "جبنة نباتية مسلوقة الفريدة",
      price: 189.00,
      currency: "AED",
      image: "assets/images/cheese_small.jpg",
      category: "dairy",
      store: "Al Farida Store",
      inStock: true,
    ),
    Product(
      id: 7,
      name: "Al Kasih Mutabal Tahini 150g",
      nameArabic: "متبل طحينة الكاشح",
      price: 4.75,
      currency: "AED",
      image: "assets/images/tahini.jpg",
      category: "deli",
      store: "Al Kasih Foods",
      inStock: true,
    ),
    Product(
      id: 8,
      name: "Ashoka Plain Paratha 3*400g",
      nameArabic: "أشوكا برتا سادة",
      price: 12.50,
      currency: "AED",
      image: "assets/images/paratha.jpg",
      category: "frozen",
      store: "Ashoka Foods",
      inStock: true,
    ),
    Product(
      id: 9,
      name: "Beirut Brown Saj",
      price: 3.00,
      currency: "AED",
      image: "assets/images/brown_saj.jpg",
      category: "bakery",
      store: "Beirut Bakery",
      inStock: true,
    ),
    Product(
      id: 10,
      name: "Beirut Burger Buns 6",
      price: 2.50,
      currency: "AED",
      image: "assets/images/burger_buns.jpg",
      category: "bakery",
      store: "Beirut Bakery",
      inStock: true,
    ),
  ];

  // Top Categories for Home Screen
  static List<Category> topCategories = [
    Category(id: 1, name: "2K Sale", image: "assets/icons/sale.png"),
    Category(id: 2, name: "Under 25 AED", image: "assets/icons/under25.png"),
    Category(id: 3, name: "Arabian Sweets", image: "assets/icons/sweets.png"),
    Category(id: 4, name: "Hello Yummies", image: "assets/icons/yummies.png"),
    Category(
        id: 5, name: "Kitchen & Dining", image: "assets/icons/kitchen.png"),
    Category(id: 6, name: "Juice & Drinks", image: "assets/icons/drinks.png"),
    Category(
        id: 7, name: "Biscuits & Wafers", image: "assets/icons/biscuits.png"),
    Category(
        id: 8, name: "Ice Cream & Frozen", image: "assets/icons/icecream.png"),
    Category(id: 9, name: "Household", image: "assets/icons/household.png"),
  ];

  // Main Categories with Subcategories
  static List<Category> mainCategories = [
    Category(
      id: 10,
      name: "Bakery",
      image: "assets/icons/bakery.png",
      subcategories: [
        SubCategory(
            id: 1, name: "Bread & Rolls", image: "assets/icons/bread.png"),
        SubCategory(
            id: 2,
            name: "Crackers & Bread Sticks",
            image: "assets/icons/crackers.png"),
        SubCategory(
            id: 3,
            name: "Croissants, Pastries & Cakes",
            image: "assets/icons/pastries.png"),
        SubCategory(
            id: 4, name: "Sweets", image: "assets/icons/sweets_sub.png"),
      ],
    ),
    Category(
      id: 11,
      name: "Beverages & Drinks",
      image: "assets/icons/beverages.png",
      subcategories: [
        SubCategory(
            id: 5, name: "Soft Drinks", image: "assets/icons/softdrinks.png"),
        SubCategory(
            id: 6, name: "Packaged Coffee", image: "assets/icons/coffee.png"),
        SubCategory(
            id: 7, name: "Kids Drinks", image: "assets/icons/kidsdrinks.png"),
        SubCategory(
            id: 8, name: "Juice & Drinks", image: "assets/icons/juice.png"),
      ],
    ),
    Category(
      id: 12,
      name: "Deli & Roastery",
      image: "assets/icons/deli.png",
      subcategories: [
        SubCategory(
            id: 9,
            name: "Deli Olives & Pickles",
            image: "assets/icons/olives.png"),
        SubCategory(
            id: 10,
            name: "Deli Mozzarella",
            image: "assets/icons/mozzarella.png"),
        SubCategory(
            id: 11, name: "Deli Cheese", image: "assets/icons/cheese_icon.png"),
        SubCategory(
            id: 12, name: "Deli Labneh", image: "assets/icons/labneh.png"),
      ],
    ),
    Category(
      id: 13,
      name: "Fresh Dairy & Eggs",
      image: "assets/icons/dairy.png",
      subcategories: [
        SubCategory(id: 13, name: "Milk", image: "assets/icons/milk.png"),
        SubCategory(id: 14, name: "Eggs", image: "assets/icons/eggs.png"),
        SubCategory(id: 15, name: "Yogurt", image: "assets/icons/yogurt.png"),
        SubCategory(id: 16, name: "Butter", image: "assets/icons/butter.png"),
      ],
    ),
    Category(
      id: 14,
      name: "Special Care",
      image: "assets/icons/special_care.png",
      subcategories: [
        SubCategory(
            id: 17, name: "Personal Care", image: "assets/icons/personal.png"),
        SubCategory(id: 18, name: "Baby Care", image: "assets/icons/baby.png"),
        SubCategory(id: 19, name: "Pet Care", image: "assets/icons/pet.png"),
        SubCategory(id: 20, name: "Toys", image: "assets/icons/toys.png"),
      ],
    ),
  ];

  // Promotional Banners
  static List<PromoBanner> promoBanners = [
    PromoBanner(
      id: 1,
      title: "Tea & Coffee Special",
      subtitle: "Premium Quality",
      price: "11.99",
      image: "assets/banners/tea_coffee.jpg",
      backgroundColor: Colors.brown,
    ),
    PromoBanner(
      id: 2,
      title: "FROM 9 TO 10 AED",
      subtitle: "Special Offers",
      image: "assets/banners/special_offer.jpg",
      backgroundColor: Colors.orange,
    ),
  ];

  // Summer Offers
  static List<PromoBanner> summerOffers = [
    PromoBanner(
      id: 3,
      title: "SODA",
      subtitle: "Refreshing Drinks",
      image: "assets/banners/soda.jpg",
      backgroundColor: Colors.blue,
    ),
    PromoBanner(
      id: 4,
      title: "Hit the Spot",
      subtitle: "Taste the Treat",
      image: "assets/banners/treats.jpg",
      backgroundColor: Colors.purple,
    ),
    PromoBanner(
      id: 5,
      title: "Cool Down at City Café",
      subtitle: "Summer Special",
      image: "assets/banners/city_cafe.jpg",
      backgroundColor: Colors.brown,
    ),
  ];

  // Wholesale Categories
  static List<WholesaleCategory> wholesaleCategories = [
    WholesaleCategory(
        id: 1,
        name: "Soft Drinks Wholesale",
        image: "assets/icons/wholesale_drinks.png"),
    WholesaleCategory(
        id: 2,
        name: "Juice Drinks Wholesale",
        image: "assets/icons/wholesale_juice.png"),
    WholesaleCategory(
        id: 3,
        name: "Rice & Legumes Wholesale",
        image: "assets/icons/wholesale_rice.png"),
    WholesaleCategory(
        id: 4,
        name: "Appetizers Wholesale",
        image: "assets/icons/wholesale_appetizers.png"),
    WholesaleCategory(
        id: 5,
        name: "Household Wholesale",
        image: "assets/icons/wholesale_household.png"),
    WholesaleCategory(
        id: 6,
        name: "Biscuits, Chocolates Wholesale",
        image: "assets/icons/wholesale_biscuits.png"),
    WholesaleCategory(
        id: 7,
        name: "Chips Wholesale",
        image: "assets/icons/wholesale_chips.png"),
    WholesaleCategory(
        id: 8,
        name: "Coffee Wholesale",
        image: "assets/icons/wholesale_coffee.png"),
    WholesaleCategory(
        id: 9,
        name: "Spices & Dried Fruits Wholesale",
        image: "assets/icons/wholesale_spices.png"),
    WholesaleCategory(
        id: 10,
        name: "Flavors & Syrups Wholesale",
        image: "assets/icons/wholesale_flavors.png"),
    WholesaleCategory(
        id: 11, name: "Tea Wholesale", image: "assets/icons/wholesale_tea.png"),
    WholesaleCategory(
        id: 12,
        name: "Cheese Wholesale",
        image: "assets/icons/wholesale_cheese.png"),
    WholesaleCategory(
        id: 13,
        name: "Pasta Noodles & Soup Wholesale",
        image: "assets/icons/wholesale_pasta.png"),
    WholesaleCategory(
        id: 14,
        name: "Frozen Specialities Wholesale",
        image: "assets/icons/wholesale_frozen.png"),
    WholesaleCategory(
        id: 15,
        name: "Water Wholesale",
        image: "assets/icons/wholesale_water.png"),
    WholesaleCategory(
        id: 16,
        name: "Spices & Dried Fruits Wholesale",
        image: "assets/icons/wholesale_dried.png"),
  ];

  // Sample User
  static User sampleUser = User(
    id: 1,
    firstName: "Mohammad",
    lastName: "Ladadweh",
    email: "mohammad@example.com",
    location: "United Arab Emirates",
    addresses: [
      Address(
        id: 1,
        name: "mohammad ladadweh",
        address: "United Arab Emirates",
        isDefault: true,
      ),
    ],
  );

  // Methods to get filtered data
  static List<Product> getProductsByCategory(String category) {
    return products.where((product) => product.category == category).toList();
  }

  static List<Product> getBestSellingProducts() {
    return products.take(4).toList();
  }

  static List<Product> getRecommendedProducts() {
    return products.skip(5).take(3).toList();
  }

  static List<Product> searchProducts(String query) {
    if (query.isEmpty) return products;
    return products
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()) ||
            (product.nameArabic?.contains(query) ?? false))
        .toList();
  }
}
