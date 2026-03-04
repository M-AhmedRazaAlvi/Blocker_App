import 'package:get/get.dart';

class SelectPayCont extends GetxController {
  RxMap<String, String> selectedPlan = <String, String>{}.obs;
  RxList<String> selectedAssets = <String>[].obs;
  RxInt selectedMethod = 1.obs;

  final assets = [
    {'id': '1', 'name': 'Better Analysis '},
    {'id': '2', 'name': 'Advance Progress'},
    {'id': '3', 'name': 'Time line records'},
  ];

  void selectPlan(Map<String, String> plan) {
    selectedPlan.assignAll(plan);
    selectedAssets.assignAll(assets.map((e) => e['id'].toString()).toList());
  }

  void toggleAsset(String id) {
    if (selectedAssets.contains(id)) {
      selectedAssets.remove(id);
    } else {
      selectedAssets.add(id);
    }
  }

  void selectMethod(int method) {
    selectedMethod.value = method;
  }
}
