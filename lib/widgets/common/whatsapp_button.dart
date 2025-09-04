// lib/widgets/common/whatsapp_button.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../constants/colors.dart';

class WhatsAppButton extends StatelessWidget {
  const WhatsAppButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 80, // Above bottom navigation
      right: 16,
      child: FloatingActionButton(
        onPressed: _launchWhatsApp,
        backgroundColor: AppColors.whatsappGreen,
        heroTag: "whatsapp",
        child: Icon(
          Icons.chat,
          color: AppColors.white,
          size: 24,
        ),
      ),
    );
  }

  void _launchWhatsApp() async {
    const phoneNumber = "1234567890"; // Replace with actual number
    const message = "Hello! I need help with 2K Shopping app.";
    final url =
        'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}';

    try {
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        // Handle error - WhatsApp not installed
        print("WhatsApp is not installed");
      }
    } catch (e) {
      print("Error launching WhatsApp: $e");
    }
  }
}
