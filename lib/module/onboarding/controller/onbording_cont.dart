import 'dart:async';
import 'package:get/get.dart';
import 'package:pblocker/module/start%20quiz/view/startquiz_view.dart';

class OnboardingController extends GetxController {
  RxBool isLoading = true.obs;
  Timer? _timer;
  @override
  void onInit() {
    super.onInit();
    _timer = Timer(const Duration(seconds: 5), () {
      Get.to(() => StartquizView());
      isLoading.value = false;
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
