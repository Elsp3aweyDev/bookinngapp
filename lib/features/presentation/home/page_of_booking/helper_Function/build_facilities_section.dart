import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/models/facility_model.dart';
import 'package:flutter/material.dart';

Widget buildFacilitiesSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text("Top-Rated Facilities", style: AppFontStyle.titleMedium),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Facility(
            icon: IconData(
              Icons.restaurant.codePoint,
              fontFamily: Icons.restaurant.fontFamily,
            ),
            label: 'Resturent',
          ),
          Facility(
            icon: IconData(
              Icons.local_cafe.codePoint,
              fontFamily: Icons.local_cafe.fontFamily,
            ),
            label: "Cafe",
          ),
          Facility(
            icon: IconData(
              Icons.wifi.codePoint,
              fontFamily: Icons.wifi.fontFamily,
            ),
            label: "Free WiFi",
          ),
          Facility(
            icon: IconData(
              Icons.local_parking.codePoint,
              fontFamily: Icons.local_parking.fontFamily,
            ),
            label: "Parking",
          ),
          Facility(
            icon: IconData(
              Icons.business_center.codePoint,
              fontFamily: Icons.business_center.fontFamily,
            ),
            label: "Business",
          ),
        ],
      ),
    ],
  );
}
