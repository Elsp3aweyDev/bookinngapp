import 'package:bookingapp/features/presentation/home/page_of_booking/helper_Function/bottom_bar.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/helper_Function/build_facilities_section.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/helper_Function/build_title_section.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/helper_Function/header_signs.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/helper_Function/media_section.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/helper_Function/overview_section.dart';
import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key, required this.bookingModel});
  static const routName = "feedPage";
  final BookingModel bookingModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: buildBottomBar(context, bookingModel),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(context, bookingModel),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    buildTitleSection(bookingModel),
                    buildFacilitiesSection(),
                    buildOverviewSection(bookingModel),
                    buildMediaSection(bookingModel),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
