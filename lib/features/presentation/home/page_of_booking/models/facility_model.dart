import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:flutter/material.dart';

class Facility extends StatelessWidget {
  const Facility({super.key, this.icon, this.label});
  final IconData? icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 28, color: AppColors.primaryColor),
        const SizedBox(height: 10),
        Text(
          label ?? "",
          style: AppFontStyle.dinFont16.copyWith(
            fontSize: 12,
            color: AppColors.grayColor,
          ),
        ),
      ],
    );
  }
}
