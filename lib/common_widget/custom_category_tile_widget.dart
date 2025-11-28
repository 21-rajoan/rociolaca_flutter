import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';

class CustomCategoryTileWidget extends StatelessWidget {
  final String title;
  const CustomCategoryTileWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          // height: 56.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.cFFFFFF.withOpacity(0.6),
            borderRadius: BorderRadius.circular(8.r),
          ),
          margin: EdgeInsets.symmetric(vertical: 8.h),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.w),
          
        ),
      ],
    );
  }
}
