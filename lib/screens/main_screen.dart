// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common/app_header.dart';
import '../widgets/common/bottom_navigation.dart';
import '../widgets/common/whatsapp_button.dart';
import '../widgets/common/sidebar_menu.dart';
import '../providers/cart_provider.dart';
import '../providers/app_provider.dart';
import './home/home_screen.dart';
import './home/categories_screen.dart';
import './cart/cart_screen.dart';
import './profile/account_screen.dart';
import './home/wholesale_screen.dart';

class MainScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final List<Widget> screens = [
          HomeScreen(),
          CategoriesScreen(),
          CartScreen(),
          AccountScreen(),
          WholesaleScreen(), // More tab
        ];

        return Scaffold(
          key: _scaffoldKey,
          drawer: SidebarMenu(),
          body: Stack(
            children: [
              Column(
                children: [
                  AppHeader(
                    onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
                  ),
                  Expanded(child: screens[appProvider.currentIndex]),
                ],
              ),
              WhatsAppButton(),
            ],
          ),
          bottomNavigationBar: Consumer<CartProvider>(
            builder: (context, cart, child) {
              return AppBottomNavigation(
                currentIndex: appProvider.currentIndex,
                cartItemCount: cart.itemCount,
                onTap: (index) {
                  appProvider.setCurrentIndex(index);
                },
              );
            },
          ),
        );
      },
    );
  }
}
