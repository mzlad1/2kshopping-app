// lib/widgets/common/sidebar_menu.dart
import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class SidebarMenu extends StatelessWidget {
  final List<MenuItem> menuItems = [
    MenuItem(title: "2k Sale", hasArrow: false),
    MenuItem(title: "All Categories", hasArrow: true),
    MenuItem(title: "Bakery", hasArrow: true),
    MenuItem(title: "Food Cupboard", hasArrow: true),
    MenuItem(title: "Frozen Food", hasArrow: true),
    MenuItem(title: "By Brand", hasArrow: true),
    MenuItem(title: "Wholesale", hasArrow: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header matching main header
          Container(
            height: 120,
            color: AppColors.primaryBlue,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.close, color: AppColors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/logo/app_logo.png',
                            height: 32,
                            width: 120,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                return ListTile(
                  title: Text(
                    item.title,
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 16,
                    ),
                  ),
                  trailing: item.hasArrow
                      ? Icon(Icons.arrow_forward_ios,
                          size: 16, color: AppColors.grey)
                      : null,
                  onTap: () {
                    Navigator.pop(context);
                    _handleMenuItemTap(context, item.title);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuItemTap(BuildContext context, String title) {
    // Handle navigation based on menu item
    switch (title.toLowerCase()) {
      case '2k sale':
        // Navigate to sale page
        break;
      case 'all categories':
        // Navigate to categories
        break;
      case 'wholesale':
        // Navigate to wholesale
        break;
      default:
        // Handle other menu items
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$title page coming soon!")),
        );
        break;
    }
  }
}

class MenuItem {
  final String title;
  final bool hasArrow;

  MenuItem({required this.title, required this.hasArrow});
}
