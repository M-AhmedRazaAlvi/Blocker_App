import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BlockListCont extends GetxController {
  final TextEditingController searchController = TextEditingController();
  RxInt selectedMode = 0.obs;
  var isBlocklistEnabled = false.obs;
  var searchText = ''.obs;
  RxList<bool> toggles = List<bool>.filled(6, false).obs;

  final List<String> modes = ["Keyword", "Website", "Apps"];

  final List<String> features = ['Blocklist Enabled'];

  void toggleFeature(int index, bool value) {
    toggles[index] = value;
  }

  void selectMode(int index) {
    selectedMode.value = index;
  }

  void toggleBlocklist() =>
      isBlocklistEnabled.value = !isBlocklistEnabled.value;

  void setSearch(String value) => searchText.value = value;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
