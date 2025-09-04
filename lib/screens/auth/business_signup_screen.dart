// lib/screens/auth/business_signup_screen.dart
import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../widgets/common/support_section.dart';

class BusinessSignupScreen extends StatefulWidget {
  @override
  _BusinessSignupScreenState createState() => _BusinessSignupScreenState();
}

class _BusinessSignupScreenState extends State<BusinessSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  // Form controllers
  final _companyNameController = TextEditingController();
  final _streetAddressController = TextEditingController();
  final _apartmentController = TextEditingController();
  final _cityController = TextEditingController();
  final _postalCodeController = TextEditingController();
  String _selectedCountry = "Select your country";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: Text("Business Signup", style: AppTextStyles.headerTitle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),

              // Header
              Text(
                "Create an account",
                style: AppTextStyles.pageTitle,
              ),
              SizedBox(height: 8),
              Text(
                "Complete form below to signup for Shopify account.",
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 24),

              // Progress Indicator
              _buildProgressIndicator(),
              SizedBox(height: 32),

              // Form Content
              if (_currentStep == 0) _buildCompanyInfoForm(),
              if (_currentStep == 1) _buildPersonalInfoForm(),
              if (_currentStep == 2) _buildTradeLicenseForm(),
              if (_currentStep == 3) _buildVATCertificateForm(),

              SizedBox(height: 32),

              // Navigation Buttons
              _buildNavigationButtons(),

              SizedBox(height: 32),
              SupportSection(),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Row(
      children: List.generate(4, (index) {
        bool isActive = index <= _currentStep;
        bool isCompleted = index < _currentStep;

        return Expanded(
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: isActive || isCompleted
                      ? AppColors.primaryBlue
                      : AppColors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: isCompleted
                      ? Icon(Icons.check, color: AppColors.white, size: 16)
                      : Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              if (index < 3)
                Expanded(
                  child: Container(
                    height: 2,
                    color: index < _currentStep
                        ? AppColors.primaryBlue
                        : AppColors.grey.withOpacity(0.3),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCompanyInfoForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFormField(
            "Company name *",
            _companyNameController,
            "Company name",
            required: true,
          ),
          SizedBox(height: 16),

          _buildFormField(
            "Street address",
            _streetAddressController,
            "Street address",
          ),
          SizedBox(height: 16),

          _buildFormField(
            "Apartment, suite, etc",
            _apartmentController,
            "Apartment, suite, etc",
          ),
          SizedBox(height: 16),

          _buildFormField(
            "City *",
            _cityController,
            "City",
            required: true,
          ),
          SizedBox(height: 16),

          _buildFormField(
            "Postal/Zip",
            _postalCodeController,
            "Postal/Zip",
          ),
          SizedBox(height: 16),

          // Country Dropdown
          Text(
            "Country",
            style: TextStyle(
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          GestureDetector(
            onTap: _showCountryPicker,
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedCountry,
                      style: TextStyle(
                        color: _selectedCountry == "Select your country"
                            ? AppColors.grey
                            : AppColors.textDark,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, color: AppColors.grey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoForm() {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(Icons.person, size: 64, color: AppColors.primaryBlue),
          SizedBox(height: 16),
          Text(
            "Personal Info & Password",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 8),
          Text(
            "This step will be implemented in the full version",
            style: TextStyle(color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTradeLicenseForm() {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(Icons.description, size: 64, color: AppColors.primaryBlue),
          SizedBox(height: 16),
          Text(
            "Trade License Submission",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 8),
          Text(
            "Upload your trade license documents",
            style: TextStyle(color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("File upload feature coming soon!")),
              );
            },
            icon: Icon(Icons.upload_file),
            label: Text("Upload Document"),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.primaryBlue),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVATCertificateForm() {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(Icons.verified, size: 64, color: AppColors.buttonGreen),
          SizedBox(height: 16),
          Text(
            "VAT Certificate",
            style: AppTextStyles.sectionTitle,
          ),
          SizedBox(height: 8),
          Text(
            "Upload your VAT certificate",
            style: TextStyle(color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("File upload feature coming soon!")),
              );
            },
            icon: Icon(Icons.upload_file),
            label: Text("Upload Certificate"),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.buttonGreen),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormField(
    String label,
    TextEditingController controller,
    String placeholder, {
    bool required = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: placeholder,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primaryBlue),
            ),
            contentPadding: EdgeInsets.all(16),
          ),
          validator: required
              ? (value) {
                  if (value?.isEmpty ?? true) {
                    return 'This field is required';
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        if (_currentStep > 0)
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _currentStep--;
                });
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.primaryBlue),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text("Previous"),
            ),
          ),
        if (_currentStep > 0) SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _handleNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: _currentStep == 3
                  ? AppColors.buttonGreen
                  : AppColors.primaryBlue,
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              _currentStep == 3 ? "Complete Signup" : "Next",
              style: AppTextStyles.button,
            ),
          ),
        ),
      ],
    );
  }

  void _handleNext() {
    if (_currentStep == 0) {
      if (_formKey.currentState?.validate() ?? false) {
        if (_selectedCountry == "Select your country") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Please select a country")),
          );
          return;
        }
        setState(() {
          _currentStep++;
        });
      }
    } else if (_currentStep < 3) {
      setState(() {
        _currentStep++;
      });
    } else {
      // Complete signup
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Business signup completed! Feature coming soon.")),
      );
      Navigator.pop(context);
    }
  }

  void _showCountryPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        height: 300,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              child: Text(
                "Select Country",
                style: AppTextStyles.sectionTitle,
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  "United Arab Emirates",
                  "Saudi Arabia",
                  "Qatar",
                  "Kuwait",
                  "Bahrain",
                  "Oman",
                ]
                    .map((country) => ListTile(
                          title: Text(country),
                          onTap: () {
                            setState(() {
                              _selectedCountry = country;
                            });
                            Navigator.pop(context);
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
  void dispose() {
    _companyNameController.dispose();
    _streetAddressController.dispose();
    _apartmentController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }
}
