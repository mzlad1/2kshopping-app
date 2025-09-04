// lib/providers/app_provider.dart
import 'package:flutter/material.dart';

class AppProvider with ChangeNotifier {
  int _currentIndex = 0;
  bool _isDrawerOpen = false;
  String _selectedLocation = "Select Emirates";
  bool _isDarkMode = false;

  int get currentIndex => _currentIndex;
  bool get isDrawerOpen => _isDrawerOpen;
  String get selectedLocation => _selectedLocation;
  bool get isDarkMode => _isDarkMode;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void setDrawerState(bool isOpen) {
    _isDrawerOpen = isOpen;
    notifyListeners();
  }

  void setLocation(String location) {
    _selectedLocation = location;
    notifyListeners();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
