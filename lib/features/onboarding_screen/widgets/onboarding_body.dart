import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/helpers/ui_helpers.dart';

class OnboardingBody extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final int index;
  final int total;
  final VoidCallback onSkip;

  const OnboardingBody({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.index,
    required this.total,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final double imageHeight =
    (media.size.height * 0.52).clamp(300.0, 403.0);

    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(AppImage.backgroundImage, fit: BoxFit.cover),
        ),
        Column(
          children: [
            SizedBox(
              height: imageHeight.h,
              width: double.infinity,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ],
        ),
        if (index < total - 1)
          Positioned(
            right: 16.w,
            top: 16.h,
            child: _SkipButton(onSkip: onSkip),
          ),
        Positioned(
          left: 0,
          right: 0,
          top: imageHeight.h + 20.h,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: UIHelper.kDefaulutPadding(),
            ),
            child: Column(
              children: [
                _buildTitleWidget(),
                UIHelper.verticalSpace(12.h),
                SizedBox(
                  width: 300.5.w,
                  child: Text(
                    description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF562D2A),
                      fontSize: 16,
                      fontFamily: 'Figtree',
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitleWidget() {
    const highlight = AppColors.c43A574;
    const dark = Color(0xFF562D2A);

    if (title == "Discover Trusted Eco Baby Product Choices") {
      return _richTitle([
        ['Discover ', dark],
        ['Trusted', highlight],
        [' Eco ', dark],
        ['Baby ', highlight],
        ['Product', dark],
        [' Choices', highlight],
      ]);
    } else if (title == "Build Personalized Baby Registry For Essentials") {
      return _richTitle([
        ['Build ', dark],
        ['Personalized', highlight],
        [' Baby ', dark],
        ['Registry', highlight],
        [' For ', dark],
        ['Essentials', highlight],
      ]);
    } else if (title == "Shop Smarter With Affiliate Links") {
      return _richTitle([
        ['Shop Smarter With ', dark],
        ['Affiliate Links', highlight],
      ]);
    }

    return Text(
      title,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: dark,
        fontSize: 32.sp,
        fontFamily: 'Darker Grotesque',
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
    );
  }

  Widget _richTitle(List<List<dynamic>> parts) {
    return SizedBox(
      width: 300.5.w,
      child: Text.rich(
        TextSpan(
          children: parts
              .map((p) => TextSpan(
            text: p[0] as String,
            style: TextStyle(
              color: p[1] as Color,
              fontSize: 32.sp,
              fontFamily: 'Darker Grotesque',
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ))
              .toList(),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _SkipButton extends StatelessWidget {
  final VoidCallback onSkip;

  const _SkipButton({required this.onSkip});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSkip,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: ShapeDecoration(
          color: Colors.black.withOpacity(0.14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50.r),
          ),
        ),
        child: Text(
          'Skip',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.sp,
            fontFamily: 'Figtree',
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
