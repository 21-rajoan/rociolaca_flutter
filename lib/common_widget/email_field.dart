import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;
  final OutlineInputBorder Function(Color) outlineBorder;
  final String? hintText; // ✅ Add optional hint text
  final String? Function(String?)? validator; // ✅ Add validator

  const EmailField({
    super.key,
    required this.controller,
    required this.outlineBorder,
    this.hintText,
    this.validator, // ✅ New parameter
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email address',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          validator: validator, // ✅ Hook into Form validation
          decoration: InputDecoration(
            hintText: hintText ?? 'Enter your email address', // ✅ Use hintText if provided
            hintStyle: const TextStyle(color: Color(0xFF919191)),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 13.h,
            ),
            enabledBorder: outlineBorder(const Color(0xFFF0F0F0)),
            focusedBorder: outlineBorder(AppColors.c43A574),
            errorBorder: outlineBorder(Colors.red),
            focusedErrorBorder: outlineBorder(Colors.red),
            border: outlineBorder(const Color(0xFFF0F0F0)),
            fillColor: const Color(0xFFFFFFFF),
            filled: true,
            errorStyle: const TextStyle(color: Colors.red, fontSize: 12), // ✅ Nicely styled error text
            helperText: ' ', // Reserve space for error text
            helperStyle: const TextStyle(fontSize: 0, height: 0), // Make helper invisible
            errorMaxLines: 2,
          ),
        ),
      ],
    );
  }
}
