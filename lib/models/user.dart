// lib/models/user.dart
class User {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String location;
  final List<Address> addresses;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.location,
    required this.addresses,
  });

  String get fullName => '$firstName $lastName';
}

class Address {
  final int id;
  final String name;
  final String address;
  final String? apartment;
  final String? city;
  final String? postalCode;
  final String? country;
  final bool isDefault;

  Address({
    required this.id,
    required this.name,
    required this.address,
    this.apartment,
    this.city,
    this.postalCode,
    this.country,
    required this.isDefault,
  });
}
