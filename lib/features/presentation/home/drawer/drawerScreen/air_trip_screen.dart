import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:flutter/material.dart';

class AirTripScreen extends StatelessWidget {
  const AirTripScreen({super.key});
  static const routName = "airTripScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Air Trip", style: AppFontStyle.textStyle30WithDin),
      ),
    );
  }
}
