import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_richtext.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/get%20premium/controller/getpremium_cont.dart';
import 'package:pblocker/module/select%20payment/controller/selectpay_cont.dart';
import 'package:pblocker/module/select%20payment/view/selectpay_view.dart';

class GetpremiumView extends StatelessWidget {
  GetpremiumView({super.key});

  final cont = Get.put(GetpremiumCont());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return AppBackground(
          child: Padding(
            padding: AppSpacing.globalPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AppSpacing.height20,
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.close),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                AppText(text: 'Get Premium', style: AppFontSize.size32W700()),
                Image.asset(
                  AppImage.premium,
                  width: 150.0.w,
                  height: 150.0.h,
                  fit: BoxFit.cover,
                ),
                Column(
                  children: List.generate(cont.plans.length, (index) {
                    return GestureDetector(
                      onTap: () => cont.selectPlan(index),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          gradient: cont.selectedIndex.value == index
                              ? AppColor.primaryGradient
                              : null,
                          borderRadius: BorderRadius.circular(
                            AppDecoration.radius17,
                          ),
                          border: Border.all(
                            color: cont.selectedIndex.value == index
                                ? Colors.transparent
                                : AppColor.grey,
                            width: 1.3,
                          ),
                        ),
                        child: Padding(
                          padding: AppSpacing.globalPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text: cont.plans[index]['title']!,
                                    color: cont.selectedIndex.value == index
                                        ? AppColor.white
                                        : AppColor.grey,
                                    style: AppFontSize.size18W600(),
                                  ),
                                  if (index == 0)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      child: AppText(
                                        text: 'Best Value',
                                        color: AppColor.white,
                                        style: AppFontSize.size10W500(),
                                      ),
                                    ),
                                ],
                              ),
                              AppText(
                                text: cont.plans[index]['price']!,
                                color: cont.selectedIndex.value == index
                                    ? AppColor.white
                                    : AppColor.grey,
                                style: AppFontSize.size14W400(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                AppButton(
                  width: double.infinity,
                  text: 'Start 7-day free trial',
                  backgroundColor: AppColor.secondry,
                  textColor: AppColor.primary,
                  onTap: () {
                    Get.put(
                      SelectPayCont(),
                    ).selectPlan(cont.plans[cont.selectedIndex.value]);
                    Get.to(() => const SelectPayView());
                  },
                ),

                AppRichText(
                  parts: [
                    TextPart(
                      text: 'you agree to the ',
                      style: AppFontSize.size11W500().copyWith(
                        color: AppColor.grey,
                      ),
                    ),
                    TextPart(
                      text: 'Terms of Service ',
                      style: AppFontSize.size12W500().copyWith(
                        color: AppColor.primary,
                      ),
                    ),
                    TextPart(
                      text: 'and ',
                      style: AppFontSize.size12W500().copyWith(
                        color: AppColor.grey,
                      ),
                    ),
                    TextPart(
                      text: 'Privacy Policy. ',
                      style: AppFontSize.size12W500().copyWith(
                        color: AppColor.primary,
                      ),
                    ),
                    TextPart(
                      text:
                          'Subscription automatically renews unless auto-renew is turned off at least 24-hours before the end of the current period.',
                      style: AppFontSize.size12W500().copyWith(
                        color: AppColor.grey,
                      ),
                    ),
                  ],
                ),
                AppSpacing.height10,
              ],
            ),
          ),
        );
      }),
    );
  }
}
