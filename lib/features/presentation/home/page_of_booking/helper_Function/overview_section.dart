import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:flutter/material.dart';

Widget buildOverviewSection(BookingModel bookingModel) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text("Overview", style: AppFontStyle.titleMedium),

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          bookingModel.description ?? "No description available.",
          style: const TextStyle(fontSize: 14),
        ),
      ),
      const SizedBox(height: 10),
    ],
  );
}
