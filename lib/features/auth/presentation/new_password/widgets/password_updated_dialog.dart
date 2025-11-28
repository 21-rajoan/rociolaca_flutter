import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/letsyou_in_screen.dart';

class PasswordUpdatedDialog extends StatelessWidget {
  final bool hasSvg;

  const PasswordUpdatedDialog({super.key, required this.hasSvg});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 80.w,
              width: 80.w,
              decoration: const BoxDecoration(
                color: Color(0xFFE7F7EE),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: hasSvg
                    ? SvgPicture.asset(
                        AppIcons.icon4,
                        width: 40.w,
                        height: 40.w,
                      )
                    : const Icon(
                        Icons.check,
                        color: Color(0xFF43A574),
                        size: 40,
                      ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'Password Updated!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF2E3227),
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Darker Grotesque',
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Your password has been changed.\nYou’re all set to log in now.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF595C53),
                fontSize: 14.sp,
                height: 1.4,
              ),
            ),
            SizedBox(height: 24.h),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop(); // Close dialog first
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const LetsyouInScreen(),
                  ),
                  (route) => false,
                );
              },
              child: Container(
                width: double.infinity,
                height: 50.h,
                decoration: BoxDecoration(
                  color: AppColors.c43A574,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    'Login Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Figtree',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
