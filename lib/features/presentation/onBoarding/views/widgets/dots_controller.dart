import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/data/models/onBoardingData/on_boarding_list.dart';
import 'package:flutter/material.dart';

class dotsController extends StatelessWidget {
  const dotsController({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(onBoardigList.length, (index) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 500),
            margin: EdgeInsets.symmetric(horizontal: 5),
            height: 10,
            width: 15,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.primaryColor,
            ),
          );
        }),
      ],
    );
  }
}
