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
import 'package:pblocker/module/select%20payment/controller/selectpay_cont.dart';
import 'package:pblocker/module/verify%20account/view/verifyaccount_view.dart';

class SelectPayView extends StatelessWidget {
  const SelectPayView({super.key});

  @override
  Widget build(BuildContext context) {
    final cont = Get.find<SelectPayCont>();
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
                        Get.to(() => VerifyaccountView());
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        appBar: CustomAppbar(text: 'Select Payment Method'),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  gradient: AppColor.primaryGradient,
                  borderRadius: BorderRadius.circular(AppDecoration.radius17),
                ),
                child: Padding(
                  padding: AppSpacing.globalPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: cont.selectedPlan['title'] ?? '',
                            color: AppColor.white,
                            style: AppFontSize.size18W600(),
                          ),
                          if (cont.selectedPlan['title'] == 'Annual')
                            Container(
                              decoration: BoxDecoration(
                                color: AppColor.green,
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
                        text: cont.selectedPlan['price'] ?? '',
                        color: AppColor.white,
                        style: AppFontSize.size14W400(),
                      ),
                    ],
                  ),
                ),
              ),
              AppText(text: 'Assets:', color: AppColor.grey),
              ...cont.assets.map((asset) {
                return InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () => cont.toggleAsset(asset['id'] ?? ''),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => cont.toggleAsset(asset['id'] ?? ''),
                          child: Container(
                            height: 25.0.h,
                            width: 25.0.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColor.primaryGradient,
                            ),
                            child: cont.selectedAssets.contains(asset['id'])
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 20,
                                  )
                                : null,
                          ),
                        ),
                        AppSpacing.width10,
                        AppText(
                          text: asset['name'] ?? '',
                          style: AppFontSize.size14W400(),
                        ),
                      ],
                    ),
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
