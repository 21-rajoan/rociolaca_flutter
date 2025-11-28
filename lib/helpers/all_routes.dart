import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/letsyou_in_screen.dart';
import 'package:rociolaca_app_new/features/home/presentation/item_details_screen/item_details_screen.dart';

import '../loading.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  static const String loadingScreen = '/Loading';
  static const String welcomeScreen = '/welcome_screen';
  static const String authScreen = '/auth_screen';
  static const String signUpScreen = '/sign_up';
  static const String signUpOtpScreen = '/sign_up_otp';
  static const String forgotPasswordScreen = '/forgot_password';
  static const String otpScreen = '/otp_password';
  static const String newPasswordScreen = '/new_password';
  static const String passwordSucessScreen = '/password_sucess';
  static const String subscriptionScreen = '/subscription';
  static const String choseCourseScreen = '/chose_course';
  static const String questionScreen = '/question_screen';
  static const String scoreScreen = '/score_screen';
  static const String recommendedPlanScreen = '/recommended_plan';
  static const String courseDetailsScreen = '/course_details';
  static const String articalDetailsScreen = '/artical_details';
  static const String taskScreen = '/task';
  static const String congratulationScreen = '/congratulation';
  static const String addReminderScreen = '/add_reminder';
  static const String reminderSucessScreen = '/reminder_sucess';
  static const String reminderScreen = '/reminder';
  static const String addJournalScreen = '/add_journal';
  static const String journalDetailsScreen = '/journal_details';
  static const String profileScreen = '/profile';
  static const String editProfileScreen = '/edit_profile';
  static const String changePasswordScreen = '/change_password';
  static const String notificationToggleScreen = '/notification_toggle';
  static const String notificationTimerScreen = '/notification_timer';
  static const String dailyAffermationScreen = '/daily_affermation';
  static const String notificationScreen = '/notification';
  static const String conversationScreen = '/conversation';

  static const String navigationScreen = '/navigation_screen';
  static const String itemDetailsScreen = '/item_details';
  static const String adviceScreen = '/advice_screen';
  static const String addItemScreen = '/add_item_screen';
  static const String clothDescriptionScreen = '/cloth_description_screen';
  static const String aboutUsScreen = '/about_us_screen';
  static const String allBabyProfileScreen = '/all_baby_profile_screen';
  static const String addBabyProfileScreen = '/add_baby_profile_screen';
  static const String updateBabyProfileScreen = '/update_baby_profile_screen';
  static const String userProfileScreen = '/user_profile';
  static const String updatePasswordScreen = '/update_password';
  static const String moduleDetailsScreen = '/module_details';
  static const String goalDetailsScreen = '/goal_details';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {




      // case Routes.itemDetailsScreen:
      //   final args = settings.arguments as Map;
      //   //
      //   if (Platform.isAndroid) {
      //     return FadedTransitionRoute(
      //         widget: ItemDetailsScreen(
      //
      //
      //           data: args["data"],
      //
      //         ),
      //         settings: settings);
      //   } else {
      //     return CupertinoPageRoute(
      //       builder: (context) => ItemDetailsScreen(
      //
      //
      //         data: args["data"],
      //       ),
      //     );
      //   }













      case Routes.loadingScreen:
        return Platform.isAndroid
            ? FadedTransitionRoute(widget: const LoadingScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => const LoadingScreen());
      case Routes.authScreen:
        return Platform.isAndroid
            ? MaterialPageRoute(settings: settings, builder: (context) => const LetsyouInScreen())
            : CupertinoPageRoute(builder: (context) => const LetsyouInScreen());


      default:
        return null;
    }
  }
}

//  weenAnimationBuilder(
//   child: Widget,
//   tween: Tween<double>(begin: 0, end: 1),
//   duration: Duration(milliseconds: 1000),
//   curve: Curves.bounceIn,
//   builder: (BuildContext context, double _val, Widget child) {
//     return Opacity(
//       opacity: _val,
//       child: Padding(
//         padding: EdgeInsets.only(top: _val * 50),
//         child: child
//       ),
//     );
//   },
// );

class FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(
                opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
                child: child,
              );
            },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
