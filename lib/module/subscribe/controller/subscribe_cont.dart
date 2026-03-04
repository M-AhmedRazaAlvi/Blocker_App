import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';

class SubscribeCont extends GetxController {
  RxMap<String, String> selectedPlan = <String, String>{}.obs;
  RxList<String> selectedAssets = <String>[].obs;
  RxInt selectedMethod = 1.obs;
  List<Map<String, String>> allAssets = [];

  void setAssets(List<Map<String, String>> assets) {
    allAssets = assets;
  }

  void selectPlan(Map<String, String> plan) {
    selectedPlan.assignAll(plan);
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

  String getAssetName(String id) {
    final asset = allAssets.firstWhereOrNull((e) => e['id'] == id);
    return asset?['name'] ?? '';
  }

  void subscribeDialog({
    required String image,
    required String title,
    required String price,
    required Widget assets,
  }) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: AppColor.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(
                    Icons.close,
                    color: AppColor.grey7A7,
                    size: 30,
                  ),
                ),
              ),
              AppSpacing.height10,
              AppText(text: "Successfully", style: AppFontSize.size20W500()),
              AppText(text: "Subscribed !", style: AppFontSize.size24W700()),
              AppSpacing.height20,
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.grey.withValues(alpha: 0.5),
                  ),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            image,
                            width: 26.0.w,
                            height: 26.0.h,
                            fit: BoxFit.cover,
                          ),
                          AppSpacing.width20,
                          AppText(text: title, style: AppFontSize.size23W500()),
                        ],
                      ),
                      AppText(text: price, style: AppFontSize.size24W700()),
                    ],
                  ),
                ),
              ),
              AppSpacing.height20,
              Align(
                alignment: Alignment.centerLeft,
                child: AppText(
                  text: "Your Facilities :",
                  style: AppFontSize.size16W700(),
                ),
              ),
              assets,
              AppSpacing.height10,
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}
