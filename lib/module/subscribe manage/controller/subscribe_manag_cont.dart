import 'package:get/get.dart';
import 'package:pblocker/constant/app_image.dart';

class SubscribeManagCont extends GetxController {
  RxInt selectedIndex = (-1).obs;
  RxList<String> selectedAssets = <String>[].obs;
  RxMap<String, String> selectedPlan = <String, String>{}.obs;

  final plans = [
    {'image': AppImage.weeklyIcon, 'title': 'Weekly', 'price': '\$39'},
    {'image': AppImage.monthlyIcon, 'title': 'Monthly', 'price': '\$79'},
    {'image': AppImage.monthlyIcon, 'title': 'Yearly', 'price': '\$99'},
  ];

  final assets = [
    {'id': '1', 'name': 'Better Analysis'},
    {'id': '2', 'name': 'Advance Progress'},
    {'id': '3', 'name': 'Time line records'},
  ];

  @override
  void onInit() {
    super.onInit();
    selectedAssets.assignAll(assets.map((e) => e['id']!).toList());
  }

  void selectPlan(int index) {
    selectedIndex.value = index;
    selectedPlan.assignAll(plans[index]);
  }

  void toggleAsset(String id) {
    if (selectedAssets.contains(id)) {
      selectedAssets.remove(id);
    } else {
      selectedAssets.add(id);
    }
  }
}
