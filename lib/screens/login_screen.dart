import 'package:flutter/material.dart';
import '../components/background.dart';
import '../widgets/screen_header.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../widgets/auth_toggle.dart';
import '../widgets/responsive_layout.dart';
import '../constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _email;
  String? _password;

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!value.contains('@')) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // TODO: Implement login logic
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login successful!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Background(
      child: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: ResponsiveLayout(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const ScreenHeader(
                      title: "LOGIN",
                      assetPath: "assets/icons/login.svg",
                    ),
                    AuthTextField(
                      hint: "Your email",
                      icon: Icons.person,
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                      onSaved: (value) => _email = value,
                    ),
                    const SizedBox(height: defaultPadding),
                    AuthTextField(
                      hint: "Your password",
                      icon: Icons.lock,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: _validatePassword,
                      onSaved: (value) => _password = value,
                    ),
                    const SizedBox(height: defaultPadding),
                    AuthButton(
                      text: "Login",
                      onPressed: _handleLogin,
                    ),
                    const SizedBox(height: defaultPadding),
                    AuthToggle(
                      isLogin: true,
                      onTap: () => Navigator.pushReplacementNamed(context, '/signup'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
