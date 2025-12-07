import 'package:bookingapp/core/blocs/NewsBooking_Cubit/booking_cubit.dart';
import 'package:bookingapp/core/functions/build_appbar_at_home.dart';
import 'package:bookingapp/core/services/get_booking_service.dart';
import 'package:bookingapp/features/presentation/home/presentation/widgets/custom_bottom_navigation_bar.dart';
import 'package:bookingapp/features/presentation/home/presentation/widgets/home_body.dart';
import 'package:bookingapp/features/presentation/home/presentation/widgets/the_drawer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const routeName = "homePage";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: TheDrawer(),
      bottomNavigationBar: CustomBottomNavigationBar(),
      appBar: buildAppbarAtHome(context),
      body: BlocProvider(
        create: (context) =>
            BookingCubit(GetBookingService(Dio()))..loadBookings(),
        child: HomeBody(),
      ),
    );
  }
}
