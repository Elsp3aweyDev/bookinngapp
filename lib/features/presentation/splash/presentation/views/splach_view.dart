import 'package:bookingapp/features/presentation/splash/presentation/views/widgets/splach_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});
  static const routeName = "Splach";
  @override
  Widget build(BuildContext context) {
    // Use an AnnotatedRegion to set the status bar to transparent for this view
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        // Allow body to extend behind the status bar
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        body: SplachViewBody(),
      ),
    );
  }
}
