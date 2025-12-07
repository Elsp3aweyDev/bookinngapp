import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

Widget buildMediaSection(BookingModel bookingModel) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text("Media", style: AppFontStyle.titleMedium),
      ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: CachedNetworkImage(
          imageUrl: bookingModel.image!,
          fit: BoxFit.cover,
          errorWidget: (context, url, error) {
            return Image.asset(Assets.imagesImageBlank);
          },
        ),
      ),
    ],
  );
}
