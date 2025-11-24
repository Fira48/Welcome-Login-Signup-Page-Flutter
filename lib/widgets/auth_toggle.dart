import 'package:flutter/material.dart';
import '../constants.dart';

class AuthToggle extends StatelessWidget {
  final bool isLogin;
  final VoidCallback onTap;

  const AuthToggle({
    super.key,
    required this.isLogin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isLogin ? "Don't have an Account? " : "Already have an Account? ",
          style: const TextStyle(color: kPrimaryColor),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            isLogin ? "Sign Up" : "Sign In",
            style: const TextStyle(
              color: kPrimaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
