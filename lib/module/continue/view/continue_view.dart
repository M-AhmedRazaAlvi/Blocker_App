import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/login/view/login_view.dart';
import 'package:pblocker/module/signup/view/signup_view.dart';

class ContinueView extends StatelessWidget {
  const ContinueView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Padding(
          padding: AppSpacing.globalPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              AppSpacing.height20,
              Image.asset(
                AppImage.logo,
                height: 220.0.h,
                width: 220.0.w,
                fit: BoxFit.fitHeight,
              ),
              Column(
                children: [
                  AppText(text: 'StopPornly', style: AppFontSize.size38W500()),
                  AppSpacing.height05,
                  AppText(
                    text: 'Stop Porns. Start Living.',
                    style: AppFontSize.size16W500(),
                  ),
                ],
              ),
              Column(
                children: [
                  AppButton(
                    text: 'Login',
                    onTap: () {
                      Get.to(() => LoginView());
                    },
                  ),
                  AppSpacing.height20,
                  AppButton(
                    text: 'Sign up',
                    onTap: () {
                      Get.to(() => SignupView());
                    },
                  ),
                ],
              ),
              AppSpacing.height10,
              Column(
                children: [
                  AppText(
                    text: 'or Continue with ',
                    color: AppColor.grey,
                    style: AppFontSize.size14W600(),
                  ),
                  AppSpacing.height20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        AppImage.google,
                        height: 40.0.h,
                        width: 40.0.w,
                      ),
                      Image.asset(
                        AppImage.facebook,
                        height: 40.0.h,
                        width: 40.0.w,
                      ),

                      Image.asset(
                        AppImage.twitter,
                        height: 40.0.h,
                        width: 40.0.w,
                      ),
                    ],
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
