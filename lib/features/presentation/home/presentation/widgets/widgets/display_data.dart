import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:bookingapp/features/presentation/home/presentation/widgets/feed_tile.dart';
import 'package:flutter/material.dart';

class DisplayDataAtHome extends StatelessWidget {
  const DisplayDataAtHome({super.key, required this.dataOfBookingModel});

  final List<BookingModel> dataOfBookingModel;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: dataOfBookingModel.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 16, left: 8, right: 8),
          child: FeedTile(bookingModel: dataOfBookingModel[index]),
        );
      },
    );
  }
}
