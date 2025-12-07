import 'package:bookingapp/core/utils/constants.dart';
import 'package:flutter/cupertino.dart';

abstract class AppFontStyle {
  static const titleMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static const dinFont16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: kDinFont,
  );
  static const textStyle30WithDin = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    fontFamily: kDinFont,
  );
  static const textStyle30 = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w600,
  );
  static const textStyle30WithCairo = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    fontFamily: kCairoFont,
  );
}
