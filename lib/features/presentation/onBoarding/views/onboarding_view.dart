library;

import 'package:bookingapp/core/blocs/on_boarding_cubit.dart';
import 'package:bookingapp/core/widgets/custom_button.dart';
import 'package:bookingapp/data/models/onBoardingData/on_boarding_list.dart';
import 'package:bookingapp/features/presentation/auth/auth_pages/login_page.dart';
import 'package:bookingapp/features/presentation/onBoarding/views/classes/dots_controller.dart';
import 'package:bookingapp/features/presentation/onBoarding/views/widgets/swap_widget_in_on_boarding.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});
  static const String routeName = "onBoardingView";

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("data".tr())),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            spacing: 15,
            children: [
              /// زر التخطي
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(LoginPage.routeName);
                    },
                    child: Text(
                      "Skip".tr(),
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              /// صفحات الـ OnBoarding
              Expanded(
                flex: 2,
                child: PageView.builder(
                  controller: pageController,
                  itemCount: onBoardigList.length, // عدد صفحات الـ onboarding
                  onPageChanged: (index) {
                    context.read<OnBoardingPageCubit>().changePage(index);
                  },
                  itemBuilder: (context, index) {
                    return SwapWidgetInOnBoarding(index: index);
                  },
                ),
              ),

              /// Dots controller (يتفاعل مع Bloc)
              DotsController(itemCount: onBoardigList.length),

              /// زر المتابعة
              CustomButton(
                theName: "Continue",
                onPressed: () {
                  final currentIndex = pageController.page?.toInt() ?? 0;
                  if (currentIndex < 2) {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.of(
                      context,
                    ).pushReplacementNamed(LoginPage.routeName);
                  }
                },
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
