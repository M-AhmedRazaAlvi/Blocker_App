import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_snakbar.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/subscribe/controller/subscribe_cont.dart';

class SubscribeView extends StatelessWidget {
  const SubscribeView({super.key});

  @override
  Widget build(BuildContext context) {
    final cont = Get.find<SubscribeCont>();
    return Obx(() {
      return Scaffold(
        bottomNavigationBar: SafeArea(
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: AppSpacing.globalPadding,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    payButton(
                      title: 'Pay With Apple Pay',
                      image: AppImage.apple,
                      isSelected: cont.selectedMethod.value == 0,
                      onTap: () => cont.selectMethod(0),
                    ),
                    const SizedBox(height: 12),
                    payButton(
                      title: 'Pay With Google Pay',
                      image: AppImage.google2,
                      isSelected: cont.selectedMethod.value == 1,
                      onTap: () => cont.selectMethod(1),
                    ),
                    AppSpacing.height20,
                    AppButton(
                      width: double.infinity,
                      text: 'Continue',
                      onTap: () {
                        if (cont.selectedAssets.isEmpty) {
                          AppSnakbar.showSnackBar(
                            'Please select Assets to proceed.',
                            isError: true,
                          );
                          return;
                        }

                        cont.subscribeDialog(
                          image: '${cont.selectedPlan['image']}',
                          title: '${cont.selectedPlan['title']}',
                          price: '${cont.selectedPlan['price']}',
                          assets: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: cont.selectedAssets.map((id) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5.0,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 25.0.h,
                                      width: 25.0.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: AppColor.primaryGradient,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                    AppSpacing.width10,
                                    AppText(
                                      text: cont.getAssetName(id),
                                      style: AppFontSize.size14W400(),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        appBar: CustomAppbar(text: 'Premium', centerTitle: false),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: AppColor.white,
                surfaceTintColor: AppColor.white,
                margin: EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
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
                                    '${cont.selectedPlan['image']}',
                                    width: 26.0.w,
                                    height: 26.0.h,
                                    fit: BoxFit.cover,
                                  ),
                                  AppSpacing.width20,
                                  AppText(
                                    text: '${cont.selectedPlan['title']}',
                                    style: AppFontSize.size23W500(),
                                  ),
                                ],
                              ),
                              AppText(
                                text: '${cont.selectedPlan['price']}',
                                style: AppFontSize.size24W700(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      AppSpacing.height10,
                      AppButton(
                        text: 'Subscribe',
                        width: double.infinity,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
              AppSpacing.height10,
              AppText(text: 'Become Premium:'),
              AppSpacing.height10,
              ...cont.selectedAssets.map((id) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Row(
                    children: [
                      Container(
                        height: 25.0.h,
                        width: 25.0.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColor.primaryGradient,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      AppSpacing.width10,
                      AppText(
                        text: cont.getAssetName(id),
                        style: AppFontSize.size14W400(),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      );
    });
  }
}

Widget payButton({
  required String title,
  required String image,
  required VoidCallback onTap,
  required bool isSelected,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(AppDecoration.radius17),
    onTap: onTap,
    child: Card(
      color: isSelected ? Color(0XFFE6E6E6) : AppColor.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(11.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.asset(
                image,
                width: 38.0.w,
                height: 38.0.h,
                fit: BoxFit.contain,
              ),
              AppText(
                text: title,
                color: AppColor.black,
                style: AppFontSize.size18W500(),
              ),
              Container(
                width: 20.0.w,
                height: 20.0.h,
                decoration: BoxDecoration(
                  color: isSelected ? AppColor.primary : AppColor.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.primary, width: 4.0),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
