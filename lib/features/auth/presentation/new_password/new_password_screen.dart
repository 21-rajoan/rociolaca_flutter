import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/common_widget/password_field.dart';
import 'package:rociolaca_app_new/common_widget/round_back_button.dart';
import 'package:rociolaca_app_new/common_widget/title&discription_header_widget.dart';
import 'package:rociolaca_app_new/features/auth/presentation/sign_in/signin_screen.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isNewObscured = true;
  bool _isConfirmObscured = true;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _onSetPassword() async {
    if (_formKey.currentState?.validate() ?? false) {
      final newPassword = _newPasswordController.text.trim();
      final confirmPassword = _confirmPasswordController.text.trim();

      try {
        bool success = await passwordSetApiRx.setPassword(
          password: newPassword,
          password_confirmation: confirmPassword,
        );

        if (success) {
          ToastUtil.showShortToast("Password set successfully!");

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const SigninScreen()),
                (route) => false,
          );
        } else {
          ToastUtil.showShortToast("Password setup failed. Please try again.");
        }
      } catch (e) {
        ToastUtil.showShortToast("Something went wrong: $e");
      }
    }
  }

  OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.r),
    borderSide: BorderSide(color: color, width: 1),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const OtpBackButton(),
                SizedBox(height: 30.h),
                const OtpHeaderWidget(
                  title: 'Create New Password',
                  description:
                  'Your new password must be different from previously used passwords.',
                ),
                SizedBox(height: 30.h),

                // 🔹 New Password Field
                PasswordField(
                  label: 'New Password',
                  controller: _newPasswordController,
                  obscureText: _isNewObscured,
                  onToggle: () =>
                      setState(() => _isNewObscured = !_isNewObscured),
                  outlineBorder: _outlineBorder,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a new password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 16.h),

                // 🔹 Confirm Password Field
                PasswordField(
                  label: 'Confirm Password',
                  controller: _confirmPasswordController,
                  obscureText: _isConfirmObscured,
                  onToggle: () =>
                      setState(() => _isConfirmObscured = !_isConfirmObscured),
                  outlineBorder: _outlineBorder,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your new password';
                    }
                    if (value != _newPasswordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 30.h),

                // 🔹 Submit Button
                CustomButton(
                  text: 'Set Password',
                  onPressed: _onSetPassword,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
