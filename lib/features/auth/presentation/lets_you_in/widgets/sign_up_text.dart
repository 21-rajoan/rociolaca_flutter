import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/features/auth/presentation/signup/signup_screen.dart';

class SignUpText extends StatelessWidget {
  const SignUpText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(
            text: 'Don’t have an account? ',
            style: TextStyle(
              color: Color(0xFF2E3227),
              fontSize: 16,
              fontFamily: 'Figtree',
              fontWeight: FontWeight.w500,
            ),
          ),
          TextSpan(
            text: 'Sign up',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SignUpScreen()),
                );
              },
            style: const TextStyle(
              color: Color(0xFF43A574),
              fontSize: 16,
              fontFamily: 'Figtree',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
