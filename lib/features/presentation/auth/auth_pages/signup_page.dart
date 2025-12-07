import 'package:bookingapp/core/blocs/signUp_Cubit/signup_cubit.dart';
import 'package:bookingapp/core/blocs/signUp_Cubit/signup_state.dart';
import 'package:bookingapp/core/functions/snackBar_message.dart';
import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/core/widgets/coustom_text_field.dart';
import 'package:bookingapp/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatelessWidget {
  static const routeName = "signUpPage";

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state.message != null) {
          snackBarMessage(context, state);
        }
      },
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey, // 🟦 Enable validation here
              child: BlocBuilder<SignUpCubit, SignUpState>(
                builder: (context, state) {
                  return Column(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Title
                      Text(
                        "Create Account",
                        style: AppFontStyle.textStyle30WithCairo.copyWith(
                          color: AppColors.primaryColor,
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Sign up to get started",
                        style: AppFontStyle.dinFont16.copyWith(
                          color: AppColors.grayColor,
                        ),
                      ),
                      // EMAIL FIELD
                      CustomTextFormField(
                        thePadding: EdgeInsets.zero,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your email";
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            return "Please enter a valid email";
                          }
                          return "";
                        },
                        preffixIcon: Icon(Icons.email_outlined),
                        controller: _emailController,
                        thelabel: "Email",
                      ),
                      // PASSWORD FIELD
                      CustomTextFormField(
                        textType: TextInputType.visiblePassword,
                        thePadding: EdgeInsets.zero,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return "";
                        },
                        preffixIcon: Icon(Icons.lock_outline),
                        controller: _passwordController,
                        thelabel: "Password",
                      ),
                      // CONFIRM PASSWORD FIELD
                      CustomTextFormField(
                        textType: TextInputType.visiblePassword,
                        thePadding: EdgeInsets.zero,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return "";
                        },
                        preffixIcon: Icon(Icons.lock_open),
                        controller: _confirmController,
                        thelabel: "Confirm Password",
                      ),

                      SizedBox(height: 20),

                      // BUTTON WITH LOADING FROM CUBIT
                      CustomButton(
                        theWidth: MediaQuery.of(context).size.width / 2,
                        theChild: state.isLoading
                            ? SizedBox(
                                height: 28,
                                width: 28,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: Colors.white,
                                ),
                              )
                            : Center(
                                child: Text(
                                  "SignUp",
                                  style: AppFontStyle.textStyle30WithDin,
                                ),
                              ),
                        onPressed: state.isLoading
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<SignUpCubit>().signUp(
                                    _emailController.text.trim(),
                                    _passwordController.text,
                                    _confirmController.text,
                                  );
                                }
                              },
                      ),
                      SizedBox(height: 5),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
