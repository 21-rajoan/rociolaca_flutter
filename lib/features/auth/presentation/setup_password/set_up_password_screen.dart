import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/common_widget/round_back_button.dart';
import 'package:rociolaca_app_new/common_widget/password_field.dart';
import 'package:rociolaca_app_new/common_widget/title&discription_header_widget.dart';
import 'package:rociolaca_app_new/features/home/presentation/home_screen/screen/home_screen.dart';
import 'package:rociolaca_app_new/networks/api_acess.dart';

import '../../../../helpers/toast.dart';

class SetUpPasswordScreen extends StatefulWidget {
  const SetUpPasswordScreen({super.key});

  @override
  State<SetUpPasswordScreen> createState() => _SetUpPasswordScreenState();
}

class _SetUpPasswordScreenState extends State<SetUpPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscureNew = true, obscureConfirm = true;

  void onContinue() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    bool success = await passwordSetApiRx.setPassword(
      password: newPasswordController.text,
      password_confirmation: confirmPasswordController.text,
    );
    if (success) {
      _showSuccess();
    } else {
      ToastUtil.showShortToast("Password setup failed. Please try again.");
    }
  }

  void _snack(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/Frame1.png', height: 170.h, width: double.infinity, fit: BoxFit.cover),
                SizedBox(height: 20.h),
                Text(
                  'Congratulations!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF2E3227),
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Darker Grotesque',
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'You have successfully Create your account to this App',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF595C53),
                    fontSize: 14.sp,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 24.h),
                CustomButton(
                  text: 'Go to home',
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (route) => false,
                    );
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }

  OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: color, width: 1),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const OtpBackButton(),
                SizedBox(height: 24.h),
                const OtpHeaderWidget(
                  title: 'Set Up Password',
                  description: 'Secure your account for future logins',
                ),
                SizedBox(height: 30.h),
                PasswordField(
                  label: 'Password',
                  controller: newPasswordController,
                  obscureText: obscureNew,
                  onToggle: () => setState(() => obscureNew = !obscureNew),
                  outlineBorder: _outlineBorder,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                PasswordField(
                  label: 'Confirm Password',
                  controller: confirmPasswordController,
                  obscureText: obscureConfirm,
                  onToggle: () => setState(() => obscureConfirm = !obscureConfirm),
                  outlineBorder: _outlineBorder,
                  validator: (value) {
                    if (value != newPasswordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30.h),
                CustomButton(
                  text: 'Confirm',
                  onPressed: onContinue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
