import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:flutter/material.dart';

Widget buildTitleSection(BookingModel bookingModel) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        bookingModel.title,
        style: AppFontStyle.dinFont16.copyWith(
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
  
      ),
      const SizedBox(height: 4),
      Text(
        bookingModel.source?.name ?? "Unknown Location",
        style: AppFontStyle.dinFont16.copyWith(color: Colors.grey),
      ),
    ],
  );
}
