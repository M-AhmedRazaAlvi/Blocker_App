import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/load%20quiz/view/loadquiz_view.dart';
import 'package:pblocker/module/continue/view/continue_view.dart';
import 'package:pblocker/module/start%20quiz/controller/startquiz_cont.dart';

class StartquizView extends StatelessWidget {
  StartquizView({super.key});
  final cont = Get.put(StartquizCont());
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldExit = await cont.closeApp();
        if (shouldExit) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: AppBackground(
          child: Padding(
            padding: AppSpacing.globalPadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppSpacing.height20,
                Image.asset(
                  AppImage.yogabrain,
                  width: 240.0.w,
                  height: 240.0.h,
                  fit: BoxFit.fitWidth,
                ),
                Column(
                  children: [
                    AppText(text: 'You’re in The'),
                    AppText(
                      text: 'Right Place!',
                      style: AppFontSize.size26W500(),
                    ),
                  ],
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
                              'Quitting porn can improve\nyour clarity, confidence and happiness.',
                          textAlign: TextAlign.center,
                          color: AppColor.white,
                          style: AppFontSize.size18W500(),
                        ),
                      ),
                    ),
                    AppSpacing.height20,
                    AppButton(
                      width: 280.0.w,
                      text: 'Start Quiz',
                      onTap: () {
                        Get.to(() => LoadquizView());
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      text: 'Already Member? ',
                      style: AppFontSize.size12W500(),
                    ),
                    AppText(
                      text: 'Login',
                      style: AppFontSize.size14W600(),
                      onTap: () {
                        Get.to(() => ContinueView());
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
