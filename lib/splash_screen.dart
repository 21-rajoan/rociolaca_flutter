import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFF4E9,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(color: AppColors.cFFF4E9),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppImage.logo,
                    width: 120.w,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 16.h),
                  Image.asset(
                    AppImage.registree1,
                    width: 140.w,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 48.h,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 60.w,
                    height: 60.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (_, child) {
                            return Transform.rotate(
                              angle: _controller.value * 2 * math.pi,
                              child: child,
                            );
                          },
                          child: SizedBox(
                            width: 58.w,
                            height: 58.w,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.5,
                              value: 0.5, // To show a semi-circle
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF43A574)),
                            ),
                          ),
                        ),
                        Container(
                          width: 50.w,
                          height: 50.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              AppIcons.registree,
                              width: 28.w,
                              height: 28.w,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  const Text(
                    'Version 1.0',
                    style: TextStyle(
                      color: Color(0xFF2E3227),
                      fontSize: 14,
                      fontFamily: 'Figtree',
                      fontWeight: FontWeight.w500,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
