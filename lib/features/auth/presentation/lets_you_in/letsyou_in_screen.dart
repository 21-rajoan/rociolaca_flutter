import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/features/auth/presentation/sign_in/signin_screen.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'widgets/social_button.dart';
import 'widgets/guest_button.dart';
import '../../../../common_widget/or_divider.dart';
import 'widgets/sign_up_text.dart';

class LetsyouInScreen extends StatelessWidget {
  const LetsyouInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: Column(
              children: [
                SizedBox(height: 24.h),
                Image.asset(AppImage.logo, width: 92, height: 92),
                const SizedBox(height: 16),
                const Text(
                  "Let's You In",
                  style: TextStyle(
                    color: Color(0xFF43A574),
                    fontSize: 32,
                    fontFamily: 'Darker Grotesque',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),

                /// ✅ Reusable Widgets
                SocialButton(
                  iconPath: AppIcons.google,
                  label: 'Continue with Google',
                  onTap: () {},
                ),
                const SizedBox(height: 20),
                SocialButton(
                  iconPath: AppIcons.apple,
                  label: 'Continue with Apple',
                  onTap: () {},
                ),
                const SizedBox(height: 20),
                const GuestButton(),
                const SizedBox(height: 32),
                const OrDivider(),
                const SizedBox(height: 32),

                /// Sign In button
                CustomButton(
                  text: 'Sign in with Email',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SigninScreen()),
                    );
                  },
                ),
                const SizedBox(height: 38),
                const SignUpText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
