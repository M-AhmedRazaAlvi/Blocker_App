import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_loading.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/load%20quiz/controller/loadquiz_cont.dart';

class LoadquizView extends StatelessWidget {
  LoadquizView({super.key});
  final cont = Get.put(LoadquizCont());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return AppBackground(
          child: Padding(
            padding: AppSpacing.globalPadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppSpacing.height20,
                Image.asset(
                  AppImage.brain,
                  width: 320.0.w,
                  height: 320.0.h,
                  fit: BoxFit.fitWidth,
                ),

                Column(
                  children: [
                    Container(
                      width: 280.0.w,
                      decoration: BoxDecoration(
                        gradient: AppColor.primaryGradient,
                        borderRadius: BorderRadius.circular(
                          AppDecoration.radius17,
                        ),
                      ),
                      child: Padding(
                        padding: AppSpacing.padding10,
                        child: AppText(
                          text:
                              'Porn can alter your brain’s reward system, making everyday joys less satisfying.',
                          textAlign: TextAlign.center,
                          color: AppColor.white,
                          style: AppFontSize.size18W500(),
                        ),
                      ),
                    ),
                    AppSpacing.height20,
                    AppText(
                      text: 'However, these changes are reversible.',
                      style: AppFontSize.size20W500(),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                AppSpacing.height10,
                cont.isLoading.value
                    ? LoadingWidget()
                    : const SizedBox.shrink(),
                AppSpacing.height20,
              ],
            ),
          ),
        );
      }),
    );
  }
}
