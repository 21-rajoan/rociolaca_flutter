import 'package:flutter/material.dart';
import 'package:rociolaca_app_new/constants/app_constants.dart';
import 'package:rociolaca_app_new/features/onboarding_screen/onboarding_screen.dart';
import 'package:rociolaca_app_new/helpers/di.dart';
import 'package:rociolaca_app_new/helpers/helper_methods.dart';
import 'package:rociolaca_app_new/networks/dio/dio.dart';
import 'package:rociolaca_app_new/splash_screen.dart';


// import 'helpers/helper_methods.dart';
// import 'constants/app_constants.dart';
// import 'helpers/app_version_updater.dart';
// import 'helpers/di.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  bool _isLoading = true;
  
  // Placeholder - replace with the real provider/controller when available.
  // Keep it typed as dynamic so accidental calls are guarded below.
  dynamic get getCourseTypeRxObj => null;

  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  loadInitialData() async {
    await setInitValue();
    bool data = appData.read(kKeyIsLoggedIn) ?? false;

    if (data) {
      String token = appData.read(kKeyAccessToken);
      DioSingleton.instance.update(token);
      // Call the method if the controller/provider is available.
      try {
        getCourseTypeRxObj?.getCourseType();
      } catch (_) {
        // ignore: avoid_print
        print('getCourseTypeRxObj not available or does not implement getCourseType');
      }
     // getRecomendedCourseRxObj.getCourse();
    
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SplashScreen();
    } else {
      bool login = appData.read(kKeyIsLoggedIn) ?? false;

      return login ? const OnboardingScreen() : const OnboardingScreen();
    }
  }
}
