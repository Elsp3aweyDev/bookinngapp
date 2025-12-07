import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.theHight,
    this.theWidth,
    this.theName,
    this.onPressed,
    this.theChild,
    this.theAlign,
  });
  final double? theHight;
  final double? theWidth;
  final String? theName;
  final void Function()? onPressed;
  final Widget? theChild;
  final TextAlign? theAlign;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: AppColors.primaryColor,
      onPressed: onPressed,
      child: SizedBox(
        width: theWidth,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 7),
          child:
              theChild ??
              Text(
                textAlign: theAlign,
                theName!,
                style: AppFontStyle.textStyle30WithDin,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
        ),
      ),
    );
  }
}
