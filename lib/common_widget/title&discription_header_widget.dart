import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpHeaderWidget extends StatelessWidget {
  final String title;
  final String description;
  final String? email;

  const OtpHeaderWidget({
    super.key,
    required this.title,
    required this.description,
    this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: const Color(0xFF2E3227),
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        if (email != null)
          RichText(
            text: TextSpan(
              style: TextStyle(
                color: const Color(0xFF595C53),
                fontSize: 16.sp,
              ),
              children: <TextSpan>[
                TextSpan(text: description),
                TextSpan(
                  text: email,
                  style: const TextStyle(
                    color: Color(0xFF43A574),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          )
        else
          Text(description,
              style: TextStyle(color: const Color(0xFF595C53), fontSize: 16.sp)),
      ],
    );
  }
}
