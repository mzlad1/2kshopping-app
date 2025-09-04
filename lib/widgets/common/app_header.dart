// lib/widgets/common/app_header.dart
import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final bool showBackButton;
  final VoidCallback? onMenuTap;
  final String? location;
  final VoidCallback? onSearchChanged;

  const AppHeader({
    Key? key,
    this.showBackButton = false,
    this.onMenuTap,
    this.location = "Select Emirates",
    this.onSearchChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryBlue,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 120,
      flexibleSpace: SafeArea(
        child: Column(
          children: [
            // Top section with menu, logo, location
            Container(
              height: 60,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      showBackButton ? Icons.arrow_back : Icons.menu,
                      color: AppColors.white,
                    ),
                    onPressed: showBackButton
                        ? () => Navigator.pop(context)
                        : (onMenuTap ??
                            () {
                              final scaffold = Scaffold.maybeOf(context);
                              if (scaffold?.hasDrawer ?? false) {
                                scaffold!.openDrawer();
                              }
                            }),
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
                  TextButton.icon(
                    onPressed: () {
                      // Handle location selection
                      _showLocationPicker(context);
                    },
                    icon: Icon(Icons.location_pin,
                        color: AppColors.white, size: 16),
                    label: Text(
                      location!,
                      style: TextStyle(color: AppColors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            // Search bar
            Container(
              height: 50,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for products",
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  suffixIcon: Icon(Icons.mic, color: Colors.grey),
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                onChanged: (value) {
                  if (onSearchChanged != null) {
                    onSearchChanged!();
                  }
                },
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _showLocationPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        height: 200,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              child: Text(
                "Select Location",
                style: AppTextStyles.pageTitle,
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  "Dubai",
                  "Abu Dhabi",
                  "Sharjah",
                  "Ajman",
                  "Ras Al Khaimah",
                  "Fujairah",
                  "Umm Al Quwain",
                ]
                    .map((emirate) => ListTile(
                          title: Text(emirate),
                          onTap: () {
                            Navigator.pop(context);
                            // Handle location selection
                          },
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(120);
}
