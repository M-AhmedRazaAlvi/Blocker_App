import 'dart:async';
import 'package:get/get.dart';
import 'package:pblocker/module/onboarding/view/onboarding_view.dart';

class SplashCont extends GetxController {
  @override
  void onReady() {
    super.onReady();
    checkNavigation();
  }

  Future<void> checkNavigation() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.offAll(() => OnboardingView());
  }
}
