import 'package:bloc/bloc.dart';
import 'package:bookingapp/features/presentation/onBoarding/views/onboarding_view.dart';
import 'package:flutter/material.dart';

part 'on_boarding_cubit_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingCubitState> {
  OnBoardingCubit() : super(OnBoardingCubitInitial());

  void excuteOnBoarding(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 4));
    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, OnboardingView.routeName);
  }
}

class OnBoardingPageCubit extends Cubit<int> {
  OnBoardingPageCubit() : super(0);

  void changePage(int index) {
    emit(index);
  }
}
