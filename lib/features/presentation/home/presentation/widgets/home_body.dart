import 'package:bookingapp/core/blocs/NewsBooking_Cubit/booking_cubit.dart';
import 'package:bookingapp/features/presentation/home/presentation/widgets/widgets/display_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => BlocProvider.of<BookingCubit>(context).loadBookings(),
      child: BlocBuilder<BookingCubit, NewsBookingState>(
        builder: (context, state) {
          if (state is GetBookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GetBookingFailure) {
            return Center(child: Text(state.errMessage));
          }

          if (state is GetBookingSuccess) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: DisplayDataAtHome(dataOfBookingModel: state.bookingList),
            );
          }

          return const Center(child: Text("No data available"));
        },
      ),
    );
  }
}
