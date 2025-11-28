import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingIndicator extends StatelessWidget {
  final int count;
  final int activeIndex;
  final Function(int) onDotTapped;

  const OnboardingIndicator({
    super.key,
    required this.count,
    required this.activeIndex,
    required this.onDotTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final bool isActive = i == activeIndex;
        return GestureDetector(
          onTap: () => onDotTapped(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            width: isActive ? 13.w : 7.w,
            height: isActive ? 13.h : 7.h,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF43A574) : const Color(0xFFE0E0E0),
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }
}
