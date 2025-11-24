import 'package:flutter/material.dart';
import '../components/background.dart';
import '../widgets/screen_header.dart';
import '../widgets/auth_button.dart';
import '../widgets/responsive_layout.dart';
import '../constants.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      child: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: ResponsiveLayout(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const ScreenHeader(
                    title: "WELCOME TO EDU",
                    assetPath: "assets/icons/chat.svg",
                  ),
                  AuthButton(
                    text: "Login",
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                  ),
                  const SizedBox(height: 16),
                  AuthButton(
                    text: "Sign Up",
                    isSecondary: true,
                    onPressed: () => Navigator.pushNamed(context, '/signup'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
