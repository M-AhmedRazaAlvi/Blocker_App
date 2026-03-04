import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/choose%20account/controller/chooseaccount_cont.dart';
import 'package:pblocker/module/choose%20account/view/chooseaccount_view.dart';
import 'package:pblocker/module/verify%20account/controller/verifyaccount_cont.dart';

class VerifyaccountView extends StatelessWidget {
  VerifyaccountView({super.key});
  final cont = Get.put(VerifyaccountCont());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        bottomNavigationBar: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppButton(
                text: 'Next',
                onTap: () {
                  Get.put(
                    ChooseAccountCont(),
                  ).selectAccount(cont.selectedIndex.value);
                  Get.to(() => ChooseAccountView());
                },
              ),
              AppSpacing.height20,
            ],
          ),
        ),
        appBar: CustomAppbar(),
        body: Padding(
          padding: AppSpacing.globalPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: 'Verify your Account',
                style: AppFontSize.size26W500(),
              ),
              AppSpacing.height50,
              AppText(
                text: 'Choose a method of verification.',
                style: AppFontSize.size16W500(),
                color: AppColor.grey,
              ),
              AppSpacing.height50,
              Column(
                children: List.generate(cont.account.length, (index) {
                  final isSelected = cont.selectedIndex.value == index;
                  final item = cont.account[index];
                  return GestureDetector(
                    onTap: () => cont.selectAccount(index),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        gradient: isSelected ? AppColor.primaryGradient : null,
                        borderRadius: BorderRadius.circular(
                          AppDecoration.radius17,
                        ),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : AppColor.grey,
                          width: 1.3,
                        ),
                      ),

                      child: Padding(
                        padding: AppSpacing.globalPadding,
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.white,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  index == 0 ? AppImage.mail : AppImage.phone,
                                  width: 24.0.w,
                                  height: 24.0.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            AppSpacing.width20,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text: item['title']!,
                                    color: isSelected
                                        ? AppColor.white
                                        : AppColor.grey,
                                    style: AppFontSize.size18W600(),
                                  ),
                                  AppText(
                                    text: item['subtitle']!,
                                    color: isSelected
                                        ? AppColor.white
                                        : AppColor.grey,
                                    style: AppFontSize.size14W400(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      );
    });
  }
}
