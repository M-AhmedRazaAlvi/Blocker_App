import 'package:get/get.dart';
import 'package:pblocker/module/your%20result/view/yourresult_view.dart';
import 'dart:async';

class LoadresultCont extends GetxController {
  RxBool isLoading = true.obs;
  Timer? _timer;
  @override
  void onInit() {
    super.onInit();
    _timer = Timer(const Duration(seconds: 3), () {
      Get.off(() => YourresultView());
      isLoading.value = false;
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    isLoading.value = false;
    super.onClose();
  }
}
