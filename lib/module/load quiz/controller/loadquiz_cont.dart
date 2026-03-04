import 'package:get/get.dart';
import 'package:pblocker/module/question%20quiz/view/question_view.dart';
import 'dart:async';

class LoadquizCont extends GetxController {
  RxBool isLoading = true.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(const Duration(seconds: 3), () {
      if (isClosed) return;
      isLoading.value = false;
      Get.off(() => const QuestionView());
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    isLoading.value = false;
    super.onClose();
  }
}
