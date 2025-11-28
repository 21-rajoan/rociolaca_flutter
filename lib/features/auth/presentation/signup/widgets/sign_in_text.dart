import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/features/auth/presentation/sign_in/signin_screen.dart';

class SignInText extends StatelessWidget {
  const SignInText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(
            text: 'Already have an account? ',
            style: TextStyle(
              color: Color(0xFF2E3227),
              fontSize: 16,
              fontFamily: 'Figtree',
              fontWeight: FontWeight.w500,
            ),
          ),
          TextSpan(
            text: 'Sign In',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const SigninScreen()),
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
