import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/data/models/onBoardingData/on_boarding_list.dart';
import 'package:flutter/material.dart';

class SwapWidgetInOnBoarding extends StatelessWidget {
  final int index; // إضافة الفهرس
  const SwapWidgetInOnBoarding({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          onBoardigList[index].title,
          style: AppFontStyle.textStyle30WithDin,
        ),
        const SizedBox(height: 15),
        Flexible(
          flex: 2,
          fit: FlexFit.loose,
          child: Image.asset(onBoardigList[index].image),
        ),
        const SizedBox(height: 15),
        Text(
          onBoardigList[index].textBody,
          textAlign: TextAlign.center,
          style: AppFontStyle.textStyle30WithCairo,
        ),
      ],
    );
  }
}
