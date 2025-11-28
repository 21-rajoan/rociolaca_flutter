import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/common_widget/email_field.dart';
import 'package:rociolaca_app_new/common_widget/round_back_button.dart';
import 'package:rociolaca_app_new/features/auth/presentation/otp/otp_verification_screen.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/common_widget/title&discription_header_widget.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart'; 

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _onContinue() async {
    if (_formKey.currentState?.validate() ?? false) {
      final email = _emailController.text.trim();

      try {
        // ✅ Call API
        bool success = await emailSendApiRxObj.emailSend(email: email);

        if (success) {
          ToastUtil.showShortToast("Email Verified Successfully");

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpVerificationScreen(email: email),
            ),
          );
        } else {
          ToastUtil.showShortToast("Email Verification Failed");
        }
      } catch (e) {
        ToastUtil.showShortToast("Something went wrong: $e");
      }
    }
  }

  OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: 1),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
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
                  title: 'Forgot Password',
                  description:
                  'Enter your email to reset your password and get back to making change',
                ),
                SizedBox(height: 30.h),
                EmailField(
                  controller: _emailController,
                  outlineBorder: _outlineBorder,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter an email";
                    } else if (!RegExp(
                        r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                        .hasMatch(value)) {
                      return "Please enter a valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                CustomButton(text: 'Continue', onPressed: _onContinue),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
