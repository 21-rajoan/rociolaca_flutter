import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';

class OnboardingButton extends StatelessWidget {
  final bool isLastPage;
  final VoidCallback onTap;

  const OnboardingButton({
    super.key,
    required this.isLastPage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 52.h,
        decoration: BoxDecoration(
          color: AppColors.c43A574,
          borderRadius: BorderRadius.circular(40.r),
        ),
        child: Center(
          child: Text(
            isLastPage ? 'Get Started' : 'Next',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontFamily: 'Figtree',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
