import 'package:bookingapp/core/blocs/signUp_Cubit/signup_state.dart';
import 'package:flutter/material.dart';

void snackBarMessage(BuildContext context, SignUpState state) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(state.message!),
      behavior: SnackBarBehavior.floating,
      backgroundColor: state.message!.contains("successful")
          ? Colors.green
          : Colors.redAccent,
    ),
  );
}
