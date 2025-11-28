import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool obscureText;
  final VoidCallback onToggle;
  final OutlineInputBorder Function(Color) outlineBorder;
  final String label;
  final String? Function(String?)? validator; // ✅ Add validator

  const PasswordField({
    super.key,
    required this.controller,
    required this.obscureText,
    required this.onToggle,
    required this.outlineBorder,
    this.label = 'Password',
    this.validator, // ✅ New parameter
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator, // ✅ Hook into Form validation
          decoration: InputDecoration(
            hintText: 'Enter your password',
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
            suffixIcon: IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: const Color(0xFF6B6B6B),
              ),
              onPressed: onToggle,
            ),
            errorStyle: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ), // ✅ Makes the error text look clean
            helperText: ' ', // Reserve space for error text
            helperStyle: const TextStyle(fontSize: 0, height: 0), // Make helper invisible
            errorMaxLines: 2,
          ),
        ),
      ],
    );
  }
}
