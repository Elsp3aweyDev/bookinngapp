import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/booking_page.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class FeedTile extends StatelessWidget {
  const FeedTile({super.key, required this.bookingModel});
  final BookingModel bookingModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(InfoPage.routName, arguments: bookingModel);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: bookingModel.image!,
              fit: BoxFit.cover,
              placeholder: (context, url) {
                return const Center(
                  child: CircularProgressIndicator(padding: EdgeInsets.all(8)),
                );
              },
              errorWidget: (context, url, error) {
                return Center(child: Image.asset(Assets.imagesImageBlank));
              },
            ),
          ),
          Text(
            bookingModel.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppFontStyle.dinFont16.copyWith(fontSize: 20),
          ),
          Text(
            bookingModel.description ?? "NOT FOUND",
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: AppFontStyle.textStyle30WithCairo.copyWith(fontSize: 15),
          ),
        ],
      ),
    );
  }
}
