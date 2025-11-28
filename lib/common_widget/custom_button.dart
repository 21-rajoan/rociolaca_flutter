// common_widget/custom_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed; // Keep VoidCallback

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  // Helper: Wrap async function into VoidCallback
  static VoidCallback wrap(Future<void> Function() asyncFn) {
    return () async {
      try {
        await asyncFn();
      } catch (e) {
        debugPrint("CustomButton Error: $e");
      }
    };
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          backgroundColor: const Color(0xFF43A574),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
    );
  }
}