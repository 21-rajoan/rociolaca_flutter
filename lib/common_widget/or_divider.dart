import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget _line() => Container(width: 60.w, height: 1, color: const Color(0xFF868686));

class OrDivider extends StatelessWidget {
  final String? text;
  const OrDivider({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _line(),
        SizedBox(width: 10.w),
        Text(
          text ?? 'Or',
          style: const TextStyle(
            color: Color(0xFF868686),
            fontSize: 14,
            fontFamily: 'Figtree',
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
        SizedBox(width: 10.w),
        _line(),
      ],
    );
  }
}
