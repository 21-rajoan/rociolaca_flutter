import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final OutlineInputBorder Function(Color) outlineBorder;
  final String labelText; // ✅ Field label (like “Full Name”)
  final String? hintText; // ✅ Placeholder text
  final String? Function(String?)? validator; // ✅ Validation support
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTap;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.outlineBorder,
    required this.labelText,
    this.hintText,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.onTap,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          onTap: onTap,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          autofocus: false,
            readOnly: readOnly,
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            validator: validator,
            decoration: InputDecoration(
              hintText: hintText ?? 'Enter your $labelText',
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
              suffixIcon: suffixIcon,
              filled: true,
              helperText: ' ', // Reserve space for error text
              helperStyle: const TextStyle(fontSize: 0, height: 0),
              errorMaxLines: 2,
              errorStyle: const TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
        ),
      ],
    );
  }
}
