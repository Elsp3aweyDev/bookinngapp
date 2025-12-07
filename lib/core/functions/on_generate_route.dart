import 'package:bookingapp/core/blocs/signUp_Cubit/signup_cubit.dart';
import 'package:bookingapp/features/presentation/auth/auth_pages/login_page.dart';
import 'package:bookingapp/features/presentation/auth/auth_pages/signup_page.dart';
import 'package:bookingapp/features/presentation/home/page_of_booking/booking_page.dart';
import 'package:bookingapp/features/presentation/home/home_page.dart';
import 'package:bookingapp/features/presentation/home/drawer/drawerScreen/about_screen.dart';
import 'package:bookingapp/features/presentation/home/drawer/drawerScreen/air_trip_screen.dart';
import 'package:bookingapp/features/presentation/home/drawer/drawerScreen/bus_trip_screen.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:bookingapp/features/presentation/onBoarding/views/onboarding_view.dart';
import 'package:bookingapp/features/presentation/splash/presentation/views/splach_view.dart';
import 'package:bookingapp/features/presentation/users/profiles/user_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AboutScreen.routName:
      return MaterialPageRoute(builder: (context) => AboutScreen());
    case HomePage.routeName:
      return MaterialPageRoute(builder: (context) => HomePage());
    case AirTripScreen.routName:
      return MaterialPageRoute(builder: (context) => AirTripScreen());
    case BusTripScreen.routName:
      return MaterialPageRoute(builder: (context) => BusTripScreen());
    case UserProfile.routName:
      return MaterialPageRoute(builder: (context) => UserProfile());
    case InfoPage.routName:
      return MaterialPageRoute(
        builder: (context) =>
            InfoPage(bookingModel: settings.arguments as BookingModel),
      );
    case SignUpPage.routeName:
      return MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => SignUpCubit(),
          child: SignUpPage(),
        ),
      );
    case LoginPage.routeName:
      return MaterialPageRoute(builder: (context) => const LoginPage());
    case OnboardingView.routeName:
      return MaterialPageRoute(builder: (context) => const OnboardingView());
    default:
      return MaterialPageRoute(builder: (context) => const SplashView());
  }
}
