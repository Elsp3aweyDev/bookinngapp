import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.thelabel,
    this.validator,
    this.preffixIcon,
    this.controller,
    this.theHintText,
    this.textType,
    this.suffixIcon,
    this.thePadding,
    this.onSaved,

    this.obscureText = false,
  });
  final String? theHintText;
  final TextInputType? textType;
  final Widget? suffixIcon;
  final Widget? preffixIcon;
  final EdgeInsetsGeometry? thePadding;
  final void Function(String?)? onSaved;
  final bool obscureText;
  final TextEditingController? controller;
  final String? thelabel;
  final String Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: thePadding ?? const EdgeInsets.symmetric(horizontal: 16),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        onSaved: onSaved,
        validator:
            validator ??
            // // standard validator
            (value) {
              if (value?.isEmpty ?? true) {
                return "field is required";
              }
              return null;
            },
        //  // validator for email
        // (value) {
        //   if (value == null || value.isEmpty) {
        //     return "Please enter your email";
        //   }
        //   if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
        //     return "Please enter a valid email";
        //   }
        //   return "";
        // },

        // // validator for password
        // (value) {
        //   if (value == null || value.isEmpty) {
        //     return "Please enter your password";
        //   }
        //   if (value.length < 6) {
        //     return "Password must be at least 6 characters";
        //   }
        //   return null;
        // },
        //////////////////////////
        keyboardType: textType,
        decoration: InputDecoration(
          fillColor: Colors.blue.shade50,
          labelStyle: AppFontStyle.textStyle30WithCairo.copyWith(fontSize: 18),
          labelText: thelabel,
          hintText: theHintText,
          hintStyle: AppFontStyle.textStyle30WithCairo.copyWith(fontSize: 13),
          suffixIcon: suffixIcon,
          prefixIcon: preffixIcon,
          // filled: true,
          // fillColor: AppColors.primaryColor,
          border: buildBorder(),
          enabledBorder: buildBorder(),
          focusedBorder: buildBorder(),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.red),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(width: 1, color: AppColors.primaryColor),
      borderRadius: BorderRadius.circular(14),
    );
  }
}
