// lib/widgets/common/support_section.dart
import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class SupportSection extends StatelessWidget {
  const SupportSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(20),
          ),
          child:
              Icon(Icons.chat_bubble_outline, color: AppColors.grey, size: 20),
        ),
        title: Text(
          "Visit our support center",
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          "Expert help & advice",
          style: TextStyle(color: AppColors.grey, fontSize: 12),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.arrow_back_ios, size: 12, color: AppColors.grey),
            SizedBox(width: 4),
            Icon(Icons.arrow_forward_ios, size: 12, color: AppColors.grey),
          ],
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Support center feature coming soon!")),
          );
        },
      ),
    );
  }
}
