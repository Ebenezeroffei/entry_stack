import 'package:entry_stack/utils/misc/toast.dart';
import 'package:entry_stack/widgets/auth/auth_wrapper.dart';
import 'package:entry_stack/widgets/buttons/custom_button.dart';
import 'package:entry_stack/widgets/text_fields/custom_textfield.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuthWrapper(
      pageTitle: "Welcome Back",
      pageInfo: "Sign in to continue",
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomTextfield.email(
              label: "Email Address",
              controller: _emailController,
            ),

            CustomTextfield.password(
              label: "Password",
              controller: _passwordController,
            ),

            // Forgot Password Link
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/forgot-password'),
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // --- YOUR CUSTOM BUTTON GOES HERE ---
            CustomButton.text(
              onPressed: () {
                Toast.info(text: "Nice");
                if (_formKey.currentState!.validate()) {
                  // Handle Login Logic
                }
              },
              text: "Sign In",
            ),
            const SizedBox(height: 24),

            // Footer - Sign Up Option
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Text(
            //       "Don't have an account? ",
            //       style: TextStyle(
            //         color: colorScheme.onSurface.withAlpha(153),
            //       ),
            //     ),
            //     GestureDetector(
            //       onTap: () {
            //         // Navigate to Register
            //       },
            //       child: Text(
            //         "Create Account",
            //         style: TextStyle(
            //           color: colorScheme.primary,
            //           fontWeight: FontWeight.bold,
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
