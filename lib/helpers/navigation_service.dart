import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/helpers/all_routes.dart';
import 'package:rociolaca_app_new/features/auth/presentation/lets_you_in/letsyou_in_screen.dart';

final class NavigationService {
  static final NavigationService _navigationService =
      NavigationService._internal();
  NavigationService._internal();
  static NavigationService get instance => _navigationService;

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<dynamic> navigateTo(String routeName) {
    // Prefer named navigation but fall back to direct pushes if the route generator
    // doesn't provide an entry (prevents the app from throwing at runtime).
    debugPrint('NavigationService.navigateTo called: $routeName');
    try {
      // handle auth route explicitly for faster path
      if (routeName == Routes.authScreen) {
        debugPrint('NavigationService: handling authScreen directly');
        return navigatorKey.currentState!
            .push(MaterialPageRoute(builder: (_) => const LetsyouInScreen()));
      }
      debugPrint('NavigationService: attempting pushNamed for $routeName');
      return navigatorKey.currentState!.pushNamed(routeName);
    } catch (e, st) {
      debugPrint('NavigationService.navigateTo failed for $routeName: $e');
      debugPrint('$st');
      // fallback for the auth screen
      if (routeName == Routes.authScreen) {
        debugPrint('NavigationService: fallback handling authScreen');
        return navigatorKey.currentState!
            .push(MaterialPageRoute(builder: (_) => const LetsyouInScreen()));
      }
      // final fallback: show a simple placeholder page to surface the problem
      return navigatorKey.currentState!.push(MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Navigation fallback')),
          body: Center(child: Text('Route not found: $routeName')),
        ),
      ));
    }
  }

  static Future<dynamic> navigateToReplacement(String routeName) =>
      navigatorKey.currentState!.pushReplacementNamed(routeName);

  static Future<dynamic> navigateToUntilReplacement(String routeName) =>
      navigatorKey.currentState!
          .pushNamedAndRemoveUntil(routeName, (route) => false);

  static Future<dynamic> popAndReplace(String routeName) async {
    return await navigatorKey.currentState!.popAndPushNamed(routeName);
  }

  static Future<dynamic> navigateToWithArgs(
    String routeName,
    Map<String, dynamic>? map,
  ) =>
      navigatorKey.currentState!.pushNamed(routeName, arguments: map);

  static Future<dynamic> popAndReplaceWihArgs(
          String routeName, Map<String, dynamic>? map) =>
      navigatorKey.currentState!.popAndPushNamed(routeName, arguments: map);

  static Future<dynamic> navigateToWithObject(
    String routeName,
    Object? obj,
  ) =>
      navigatorKey.currentState!.pushNamed(routeName, arguments: obj);

  static Future<dynamic> navigateToReplacementWithObject(
    String routeName,
    Object? obj,
  ) =>
      navigatorKey.currentState!
          .pushReplacementNamed(routeName, arguments: obj);

  static get goBack => navigatorKey.currentState!.pop();

  static get goBeBack => navigatorKey.currentState!.canPop();

  static get context => navigatorKey.currentContext;
}
