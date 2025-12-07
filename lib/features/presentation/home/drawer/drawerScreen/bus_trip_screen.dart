import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:flutter/material.dart';

class BusTripScreen extends StatelessWidget {
  const BusTripScreen({super.key});
  static const routName = "busTripScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Bus Trip", style: AppFontStyle.textStyle30WithDin),
      ),
    );
  }
}
