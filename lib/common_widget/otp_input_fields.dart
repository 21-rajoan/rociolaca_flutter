import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';

class OtpInputFields extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;

  const OtpInputFields({
    super.key,
    required this.controllers,
    required this.focusNodes,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < 4; i++) ...[
          SizedBox(
            width: 62.w,
            height: 59.w,
            child: TextField(
              controller: controllers[i],
              focusNode: focusNodes[i],
              onChanged: (value) {
                if (value.length == 1 && i < 3) {
                  focusNodes[i + 1].requestFocus();
                } else if (value.isEmpty && i > 0) {
                  focusNodes[i - 1].requestFocus();
                }
              },
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 10.h),
                counterText: '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: Color(0xFFF0F0F0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(
                    color: AppColors.c43A574,
                    width: 1.5,
                  ),
                ),
              ),
              style: TextStyle(
                fontSize: 24.sp,
                fontFamily: 'Figtree',
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (i < 3) SizedBox(width: 16.w),
        ],
      ],
    );
  }
}
