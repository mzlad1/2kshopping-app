// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      // Mock successful login
      if (email == "test@example.com" && password == "password") {
        _user = User(
          id: 1,
          firstName: "Mohammad",
          lastName: "Ladadweh",
          email: email,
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
        _isAuthenticated = true;
      } else {
        throw Exception("Invalid email or password");
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      _user = User(
        id: DateTime.now().millisecondsSinceEpoch,
        firstName: firstName,
        lastName: lastName,
        email: email,
        location: "United Arab Emirates",
        addresses: [],
      );
      _isAuthenticated = true;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    _user = null;
    _isAuthenticated = false;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void updateUserProfile({
    String? firstName,
    String? lastName,
    String? location,
  }) {
    if (_user != null) {
      _user = User(
        id: _user!.id,
        firstName: firstName ?? _user!.firstName,
        lastName: lastName ?? _user!.lastName,
        email: _user!.email,
        location: location ?? _user!.location,
        addresses: _user!.addresses,
      );
      notifyListeners();
    }
  }

  void addAddress(Address address) {
    if (_user != null) {
      List<Address> addresses = List.from(_user!.addresses);
      // If this is the first address or set as default, make others non-default
      if (address.isDefault || addresses.isEmpty) {
        addresses = addresses
            .map((addr) => Address(
                  id: addr.id,
                  name: addr.name,
                  address: addr.address,
                  apartment: addr.apartment,
                  city: addr.city,
                  postalCode: addr.postalCode,
                  country: addr.country,
                  isDefault: false,
                ))
            .toList();
      }

      addresses.add(address);

      _user = User(
        id: _user!.id,
        firstName: _user!.firstName,
        lastName: _user!.lastName,
        email: _user!.email,
        location: _user!.location,
        addresses: addresses,
      );
      notifyListeners();
    }
  }

  void removeAddress(int addressId) {
    if (_user != null) {
      List<Address> addresses =
          _user!.addresses.where((addr) => addr.id != addressId).toList();

      _user = User(
        id: _user!.id,
        firstName: _user!.firstName,
        lastName: _user!.lastName,
        email: _user!.email,
        location: _user!.location,
        addresses: addresses,
      );
      notifyListeners();
    }
  }
}
