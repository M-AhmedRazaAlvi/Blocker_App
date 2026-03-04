import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/app_textfield.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/forgot/view/forgot_view.dart';
import 'package:pblocker/module/get%20premium/view/getpremium_view.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(),
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height,
              child: Padding(
                padding: AppSpacing.globalPadding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(text: 'Sign up', style: AppFontSize.size26W500()),
                    Column(
                      children: [
                        AppTextfield(
                          labelText: 'Name',
                          hintText: 'Write your name',
                        ),
                        AppSpacing.height10,
                        AppTextfield(
                          labelText: 'Email',
                          hintText: 'Write email address',
                        ),
                        AppSpacing.height10,
                        AppTextfield(
                          isPasswordField: true,
                          labelText: 'Password',
                          hintText: 'Write Password 8 Characters',
                        ),
                        AppSpacing.height20,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            AppText(
                              text: 'Forget Password ?',
                              textAlign: TextAlign.end,
                              style: AppFontSize.size16W500(),
                              onTap: () => Get.to(() => const ForgotView()),
                            ),
                          ],
                        ),
                      ],
                    ),
                    AppButton(
                      text: 'Sign up',
                      onTap: () {
                        if (!Get.isBottomSheetOpen!) {
                          Get.bottomSheet(
                            GetpremiumView(),
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                          );
                        }
                      },
                    ),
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
                    SizedBox.shrink(),
                    AppSpacing.height20,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
