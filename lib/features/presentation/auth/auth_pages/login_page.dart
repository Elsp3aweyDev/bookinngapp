import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/features/presentation/auth/google_sign_in_service.dart';
import 'package:bookingapp/features/presentation/auth/auth_pages/signup_page.dart';
import 'package:bookingapp/features/presentation/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  static const routeName = "loginPage";
  @override
  Widget build(BuildContext context) {
    final googleSignInService = GoogleSignInService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Welcome to BookingApp"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Login to your account",
              style: AppFontStyle.textStyle30WithDin,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, HomePage.routeName);
                // Handle login logic
              },
              child: const Text("Login"),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.of(context).pushNamed(SignUpPage.routeName);
              },
              child: const Text("Don't have an account? Sign up"),
            ),
            TextButton(
              onPressed: () {
                // Handle forgot password logic
              },
              child: const Text("Forgot Password?"),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                final account = await googleSignInService.signInWithGoogle();
                if (account != null) {
                  print('Signed in as: ${account.displayName}');
                } else {
                  print('Sign-In failed');
                }
              },
              icon: SvgPicture.asset(Assets.imagesLoginGoogle, width: 30),
              label: const Text('Sign in with Google'),
            ),
          ],
        ),
      ),
    );
  }
}
