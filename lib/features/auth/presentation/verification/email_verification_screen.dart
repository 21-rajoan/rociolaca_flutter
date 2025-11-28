import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/features/auth/presentation/setup_password/set_up_password_screen.dart';
import 'package:rociolaca_app_new/common_widget/custom_button.dart';
import 'package:rociolaca_app_new/common_widget/round_back_button.dart';
import 'package:rociolaca_app_new/common_widget/otp_input_fields.dart';
import 'package:rociolaca_app_new/common_widget/title&discription_header_widget.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String email;


  const EmailVerificationScreen({super.key, required this.email, });

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  late List<TextEditingController> _otpControllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _otpControllers = List.generate(4, (_) => TextEditingController());
    _focusNodes = List.generate(4, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void onVerify() async {

      String otp = _otpControllers.map((e) => e.text).join();
      if (otp.length < 4) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter the full OTP'),
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }
      bool success = await resendOtpApiRxObj.resend(
          email: widget.email,
          otp: _otpControllers.map((e) => e.text).join(),
          action:  "email_verification");
      if(success) {
        ToastUtil.showShortToast("OTP Verified Successfully");
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SetUpPasswordScreen(),
          ),
        );
      } else {
        ToastUtil.showShortToast("OTP Verification Failed");
      }
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              const OtpBackButton(),

              SizedBox(height: 24.h),

              OtpHeaderWidget(
                title: 'Email Verification',
                description:
                    'To ensure the safety and reliability of our community, please enter the 4-digit OTP sent to ',
                email: widget.email,
              ),

              SizedBox(height: 30.h),

              OtpInputFields(
                controllers: _otpControllers,
                focusNodes: _focusNodes,
              ),

              SizedBox(height: 32.h),

              CustomButton(
                text: 'Verify',
                onPressed: onVerify,

              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
