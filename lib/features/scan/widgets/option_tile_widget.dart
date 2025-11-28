import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionTileWidget extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool danger;
  final VoidCallback? onTap;

  const OptionTileWidget({
    super.key,
    required this.icon,
    required this.text,
    this.danger = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        child: Row(
          children: [
            Text(text, style: TextStyle(fontSize: 14.sp, color: Colors.black)),
            const Spacer(),
            Icon(icon, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
