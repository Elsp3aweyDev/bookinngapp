import 'package:bookingapp/core/blocs/on_boarding_cubit.dart';
import 'package:bookingapp/core/utils/app_Images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplachViewBody extends StatelessWidget {
  const SplachViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OnBoardingCubit>().excuteOnBoarding(context);
    });
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [SvgPicture.asset(Assets.imagesBranche)],
          ),
          SvgPicture.asset(Assets.imagesBooking),
          SvgPicture.asset(Assets.imagesCircles, fit: BoxFit.fill),
        ],
      ),
    );
  }
}
