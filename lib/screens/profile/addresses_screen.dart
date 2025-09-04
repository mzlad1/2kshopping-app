// lib/screens/profile/addresses_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/user.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../widgets/common/support_section.dart';

class AddressesScreen extends StatefulWidget {
  @override
  _AddressesScreenState createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: Text("Addresses", style: AppTextStyles.headerTitle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          if (!auth.isAuthenticated || auth.user == null) {
            return Center(
              child: Text("Please login to view addresses"),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 16),

                // Account Home Button
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back, size: 16),
                      label: Text("Account home"),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.buttonGreen),
                        foregroundColor: AppColors.buttonGreen,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),

                // Addresses Title
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        "Addresses",
                        style: AppTextStyles.pageTitle,
                      ),
                      SizedBox(width: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "${auth.user!.addresses.length}",
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),

                // Addresses List
                if (auth.user!.addresses.isNotEmpty) ...[
                  ...auth.user!.addresses
                      .map((address) => _buildAddressCard(address, auth))
                      .toList(),
                ] else ...[
                  _buildEmptyAddresses(),
                ],

                SizedBox(height: 16),

                // Add New Address Button
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showAddAddressDialog(context, auth),
                      icon: Icon(Icons.add, color: AppColors.white),
                      label: Text("Add a new address",
                          style: AppTextStyles.button),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonGreen,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 32),
                SupportSection(),

                // Back to Top
                Container(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Back to top",
                        style: TextStyle(color: AppColors.grey),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_up, color: AppColors.grey),
                    ],
                  ),
                ),
                SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddressCard(Address address, AuthProvider auth) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: address.isDefault
                ? AppColors.primaryBlue.withOpacity(0.3)
                : AppColors.lightGrey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (address.isDefault)
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "Default address",
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    if (address.isDefault) SizedBox(height: 8),
                    Text(
                      address.name,
                      style: AppTextStyles.sectionTitle,
                    ),
                    SizedBox(height: 4),
                    Text(
                      address.address,
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              TextButton(
                onPressed: () => _showEditAddressDialog(context, auth, address),
                child: Text(
                  "Edit",
                  style: TextStyle(color: AppColors.primaryBlue),
                ),
              ),
              SizedBox(width: 16),
              TextButton(
                onPressed: () =>
                    _showDeleteAddressDialog(context, auth, address),
                child: Text(
                  "Delete",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyAddresses() {
    return Container(
      margin: EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 64,
            color: AppColors.grey,
          ),
          SizedBox(height: 16),
          Text(
            "No addresses added",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 8),
          Text(
            "Add your first address to get started",
            style: TextStyle(color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  void _showAddAddressDialog(BuildContext context, AuthProvider auth) {
    final nameController = TextEditingController();
    final addressController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add New Address"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  addressController.text.isNotEmpty) {
                final newAddress = Address(
                  id: DateTime.now().millisecondsSinceEpoch,
                  name: nameController.text,
                  address: addressController.text,
                  isDefault: auth.user!.addresses.isEmpty,
                );
                auth.addAddress(newAddress);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Address added successfully")),
                );
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue),
            child: Text("Add", style: TextStyle(color: AppColors.white)),
          ),
        ],
      ),
    );
  }

  void _showEditAddressDialog(
      BuildContext context, AuthProvider auth, Address address) {
    final nameController = TextEditingController(text: address.name);
    final addressController = TextEditingController(text: address.address);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit Address"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              // In a real app, you'd update the address here
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Address updated successfully")),
              );
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue),
            child: Text("Update", style: TextStyle(color: AppColors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteAddressDialog(
      BuildContext context, AuthProvider auth, Address address) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Address"),
        content: Text("Are you sure you want to delete this address?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              auth.removeAddress(address.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Address deleted successfully")),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text("Delete", style: TextStyle(color: AppColors.white)),
          ),
        ],
      ),
    );
  }
}
