import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/assets_helper/app_color.dart';
import 'package:rociolaca_app_new/assets_helper/app_image.dart';
import 'package:rociolaca_app_new/constants/app_constants.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/letsyou_in_screen.dart';
import 'package:rociolaca_app_new/features/onboarding_screen/model/welcome_model.dart';
import 'package:rociolaca_app_new/helpers/di.dart';
import 'package:rociolaca_app_new/features/onboarding_screen/widgets/onboarding_body.dart';
import 'package:rociolaca_app_new/features/onboarding_screen/widgets/onboarding_indicator.dart';
import 'package:rociolaca_app_new/features/onboarding_screen/widgets/onboarding_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _activeIndex = 0;
  bool _isLastPage = false;

  final List<WelcomeModel> onboardingList = [
    WelcomeModel(
      title: "Discover Trusted Eco Baby Product Choices",
      desciption:
      "Carefully chosen items encourage sustainable parenting using certifications, safe materials, authenticity.",
      imagePath: AppImage.onBoarding1,
    ),
    WelcomeModel(
      title: "Build Personalized Baby Registry For Essentials",
      desciption:
      "Organize baby must-haves, nursery decor, feeding accessories, clothing, and meaningful gifting needs.",
      imagePath: AppImage.onBoarding2,
    ),
    WelcomeModel(
      title: "Shop Smarter With Affiliate Links",
      desciption:
      "Enjoy smooth purchase flow linking external trusted stores, supporting eco vision and project growth.",
      imagePath: AppImage.onBoarding3,
    ),
  ];

  void _onPageChanged(int index) {
    setState(() {
      _activeIndex = index;
      _isLastPage = index == onboardingList.length - 1;
    });
  }

  void _onNext() {
    if (_activeIndex < onboardingList.length - 1) {
      _pageController.animateToPage(
        _activeIndex + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _completeOnboarding() {
    try {
      appData.write(kKeyIsFirst, false);
    } catch (_) {}
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LetsyouInScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFF4E9,
      body: SafeArea(
        child: Stack(
          children: [
            /// PageView
            PageView.builder(
              controller: _pageController,
              itemCount: onboardingList.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (_, index) {
                final item = onboardingList[index];
                return OnboardingBody(
                  title: item.title,
                  description: item.desciption,
                  imagePath: item.imagePath,
                  index: index,
                  total: onboardingList.length,
                  onSkip: _completeOnboarding,
                );
              },
            ),

            /// Indicators
            Positioned(
              left: 0,
              right: 0,
              bottom: 110.h,
              child: OnboardingIndicator(
                count: onboardingList.length,
                activeIndex: _activeIndex,
                onDotTapped: (index) {
                  _pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ),

            /// Next / Get Started Button
            Positioned(
              left: 20.w,
              right: 20.w,
              bottom: 40.h,
              child: OnboardingButton(
                isLastPage: _isLastPage,
                onTap: _onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
