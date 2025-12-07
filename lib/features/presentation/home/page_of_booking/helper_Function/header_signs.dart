import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

Widget buildHeader(BuildContext context, BookingModel bookingModel) {
  return Stack(
    children: [
      SizedBox(
        height: 300,
        width: double.infinity,
        child: CachedNetworkImage(
          placeholder: (context, url) {
            return Center(child: Image.asset(Assets.imagesImageBlank));
          },
          fit: BoxFit.cover,
          imageUrl: bookingModel.image ?? '',
          errorWidget: (context, url, error) {
            return Center(child: Image.asset(Assets.imagesImageBlank));
          },
        ),
      ),

      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _circleIcon(
              Icons.arrow_back_ios_new_rounded,
              () => Navigator.pop(context),
            ),
            _circleIcon(Icons.share, () {}),
          ],
        ),
      ),
    ],
  );
}

Widget _circleIcon(IconData icon, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: CircleAvatar(
      radius: 18,
      backgroundColor: Colors.white.withAlpha(170),
      child: Icon(icon, color: Colors.black),
    ),
  );
}
