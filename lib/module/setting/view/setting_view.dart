import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/faq/view/faq_view.dart';
import 'package:pblocker/module/setting/controller/setting_cont.dart';
import 'package:pblocker/module/subscribe%20manage/view/subscribe_manage_view.dart';

import '../../breath exercise/view/breath_exercise_view.dart';
import '../../profile/profile_view/profile_view.dart';

class SettingView extends StatelessWidget {
  SettingView({super.key});

  final cont = Get.put(SettingCont());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: CustomAppbar(text: 'Settings', centerTitle: false, automaticallyImplyLeading: false),
        body: SafeArea(
          child: Padding(
            padding: AppSpacing.globalPadding,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: AppColor.black.withValues(alpha: 0.8)),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          text: 'Current Subscription:',
                          color: AppColor.grey48B,
                          style: AppFontSize.size18W700(),
                        ),
                        AppText(text: 'Free', style: AppFontSize.size18W700()),
                      ],
                    ),
                  ),
                  AppSpacing.height20,
                  AppButton(text: "Go Premium", width: double.infinity, onTap: () {}),
                  AppSpacing.height30,
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cont.settingsList.length,
                    separatorBuilder: (_, __) => AppSpacing.height05,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          switch (cont.settingsList[index]['title']) {
                            case 'My Account':
                              Get.to(() => ProfileView());
                              break;
                            case 'Notifications':
                              cont.toggleNotification();
                              break;
                            case 'Subscription management':
                              Get.to(() => SubscribeManageView());
                              break;
                            case 'Breathing Exercise':
                              Get.to(() => BreathExerciseView());
                              break;
                            default:
                              break;
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.0.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                text: cont.settingsList[index]['title'],
                                color: AppColor.grey48B,
                                style: AppFontSize.size18W500(),
                              ),
                              cont.settingsList[index]['title'] == 'Notifications'
                                  ? Obx(() {
                                      return AnimatedContainer(
                                        duration: const Duration(milliseconds: 250),
                                        width: 42.0.w,
                                        height: 22.0.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          gradient: cont.isNotificationEnabled.value
                                              ? AppColor.primaryGradient
                                              : LinearGradient(colors: [Colors.grey.shade300, Colors.grey.shade200]),
                                        ),
                                        child: AnimatedAlign(
                                          duration: const Duration(milliseconds: 250),
                                          alignment: cont.isNotificationEnabled.value
                                              ? Alignment.centerRight
                                              : Alignment.centerLeft,
                                          child: Container(
                                            width: 18.0.w,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient: cont.isNotificationEnabled.value
                                                  ? LinearGradient(colors: [Colors.white, Colors.white])
                                                  : AppColor.primaryGradient,
                                              boxShadow: [
                                                BoxShadow(color: Colors.black26, blurRadius: 3, offset: Offset(0, 1)),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    })
                                  : Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColor.grey48B),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  AppSpacing.height20,
                  Divider(height: 2.0.h),
                  AppSpacing.height20,
                  AppText(text: 'Support', color: AppColor.grey48B),
                  AppSpacing.height10,
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cont.supportList.length,
                    separatorBuilder: (_, __) => AppSpacing.height05,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          switch (cont.supportList[index]['title']) {
                            case 'Log out':
                              cont.logout();
                              break;
                            case 'FAQ':
                              Get.to(() => FAQView());
                              break;
                            default:
                              break;
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.0.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                text: cont.supportList[index]['title'],
                                color: cont.supportList[index]['title'] == 'Log out' ? AppColor.red : AppColor.grey48B,
                                decoratio: cont.supportList[index]['title'] == 'Log out'
                                    ? TextDecoration.underline
                                    : null,
                                style: AppFontSize.size18W500(),
                              ),
                              Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColor.grey48B),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
