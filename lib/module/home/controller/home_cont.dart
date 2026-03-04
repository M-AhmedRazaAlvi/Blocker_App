import 'package:get/get.dart';

class HomeCont extends GetxController {
  RxList<bool> toggles = List<bool>.filled(6, false).obs;
  RxInt selectedMode = 1.obs;
  final List<String> modes = ["Off", "On", "Strict"];

  final List<String> features = [
    'Prevent Uninstall',
    'Block VPNs/Proxies',
    'Force Safe Search Mode',
    'Porn App Blocking',
    'AI Image Detection',
    'AI Video Detection',
  ];

  void toggleFeature(int index, bool value) {
    toggles[index] = value;
  }

  void selectMode(int index) {
    selectedMode.value = index;
  }
}
