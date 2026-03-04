import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';

class SettingCont extends GetxController {
  RxBool isNotificationEnabled = true.obs;

  RxList<Map<String, dynamic>> settingsList = [
    {'title': 'My Account'},
    {'title': 'Notifications'},
    {'title': 'Language'},
    {'title': 'Subscription management'},
    {'title': 'Breathing Exercise'},
  ].obs;

  RxList<Map<String, dynamic>> supportList = [
    {'title': 'FAQ'},
    {'title': 'Privacy Policy'},
    {'title': 'Terms & Conditions'},
    {'title': 'Log out'},
  ].obs;

  void toggleNotification() {
    isNotificationEnabled.value = !isNotificationEnabled.value;
  }

  void logout() {
    Get.bottomSheet(
      SafeArea(
        child: Container(
          padding: AppSpacing.globalPadding,
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(text: "Log out", style: AppFontSize.size32W700()),
              AppSpacing.height10,
              AppText(
                text: "Are you sure you want to Log out ?",
                style: AppFontSize.size14W400(),
                color: AppColor.black151,
              ),
              AppSpacing.height30,
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: 'Cancel',
                      textColor: AppColor.black151,
                      backgroundColor: AppColor.white,
                      onTap: () => Get.back(),
                    ),
                  ),
                  AppSpacing.width15,
                  Expanded(
                    child: AppButton(
                      text: 'Logout',
                      borderRadius: AppDecoration.radius23,
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
