import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:flutter/material.dart';

Widget buildBottomBar(BuildContext context, BookingModel bookingModel) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 150,
          height: 50,
          child: Center(
            child: Text(
              "\$${bookingModel.price}/night",
              style: AppFontStyle.textStyle30.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () {},
          child: Text(
            "Booking Now",
            style: AppFontStyle.titleMedium.copyWith(
              color: AppColors.blackColor,
            ),
          ),
        ),
      ],
    ),
  );
}
