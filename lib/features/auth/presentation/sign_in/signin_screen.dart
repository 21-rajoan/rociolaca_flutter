import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/assets_helper/app_lottie.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/widgets/sign_up_text.dart';
import 'package:rociolaca_app_new/common_widget/or_divider.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/widgets/social_button.dart';
import 'package:rociolaca_app_new/helpers/toast.dart';
import 'package:rociolaca_app_new/navigation_screen.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';
import 'widgets/sign_in_header.dart';
import '../../../../common_widget/email_field.dart';
import '../../../../common_widget/password_field.dart';
import 'widgets/remember_forgot_row.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  bool _obscurePassword = true;
  bool _rememberMe = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: 1),
  );

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    // Validate form first
    if (_formKey.currentState!.validate()) {

      setState(() {
        _isLoading = true;
      });
      try {
        bool success = await logInApiRxObj.logIn(
          password: _passwordController.text,
          email: _emailController.text,
        );

        if (success) {
          ToastUtil.showShortToast("Login Success");
          if (mounted) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const NavigationScreen()),
              (route) => false,
            );
          }
        } else {
          ToastUtil.showShortToast("Login Unsuccessful");
        }
      } catch (e) {
        ToastUtil.showShortToast("Something went wrong: $e");
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const headerHeight = 220.0;
    const overlap = 40.0;
    const horizontalPadding = 20.0;

    return Scaffold(
      backgroundColor: AppColors.c43A574,
      body: Stack(  // Wrap everything in Stack
        children: [
          // Main Content (your current UI)
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  child: Stack(
                    children: [
                      const SignInHeader(),
                      Padding(
                        padding: const EdgeInsets.only(top: headerHeight - overlap),
                        child: SafeArea(
                          top: false,
                          bottom: false,
                          child: SingleChildScrollView(
                            child: Container(
                              constraints: BoxConstraints(
                                minHeight: MediaQuery.of(context).size.height -
                                    (headerHeight - overlap),
                              ),
                              decoration: const BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(24),
                                  topRight: Radius.circular(24),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 12,
                                    offset: Offset(0, -4),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.fromLTRB(
                                  horizontalPadding, 22, horizontalPadding, 30),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    EmailField(
                                      controller: _emailController,
                                      outlineBorder: _outlineBorder,
                                      hintText: "Enter your email address",
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Please enter an email";
                                        } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                                            .hasMatch(value)) {
                                          return "Please enter a valid email";
                                        }
                                        return null;
                                      },
                                    ),
                                    const SizedBox(height: 14),
                                    PasswordField(
                                      controller: _passwordController,
                                      obscureText: _obscurePassword,
                                      onToggle: () => setState(
                                              () => _obscurePassword = !_obscurePassword),
                                      outlineBorder: _outlineBorder,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Please enter a password";
                                        } else if (value.length < 6) {
                                          return "Password must be at least 6 characters";
                                        }
                                        return null;
                                      },
                                    ),
                                    const SizedBox(height: 12),
                                    RememberForgotRow(
                                      rememberMe: _rememberMe,
                                      onChanged: (v) =>
                                          setState(() => _rememberMe = v ?? false),
                                    ),
                                    const SizedBox(height: 20),
                                    CustomButton(
                                      text: 'Sign In',
                                      onPressed: _handleSignIn,
                                    ),
                                    const SizedBox(height: 20),
                                    const OrDivider(text: 'Or continue with'),
                                    const SizedBox(height: 20),
                                    SocialButton(
                                      iconPath: AppIcons.google,
                                      label: 'Continue with Google',
                                      onTap: () {},
                                    ),
                                    const SizedBox(height: 12),
                                    SocialButton(
                                      iconPath: AppIcons.apple,
                                      label: 'Continue with Apple',
                                      onTap: () {},
                                    ),
                                    const SizedBox(height: 20),
                                    const Center(child: SignUpText()),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Loading Overlay (Centered Lottie)
          if (_isLoading)
            Container(
              height: double.infinity,
              width: double.infinity,
              color: Colors.black.withOpacity(0.4), // Semi-transparent background
              child: Lottie.asset(AppLottie.loading,height: 100,width: 100,backgroundLoading: true),
            ),
        ],
      ),
    );
  }
}
