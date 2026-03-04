import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/app_textfield.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/module/create%20password/view/createpass_view.dart';

class ForgotView extends StatelessWidget {
  const ForgotView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(),
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppSpacing.globalPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'Forgotten password',
                    style: AppFontSize.size23W500(),
                  ),
                  AppSpacing.height10,
                  AppText(
                    text:
                        'Please enter an email address that you used to create account with so we can send you an email to reset your password.',
                    color: AppColor.grey,
                    style: AppFontSize.size14W400(),
                  ),
                  AppSpacing.height30,
                  AppTextfield(
                    labelText: 'Email',
                    hintText: 'Please Enter Email',
                  ),
                  AppSpacing.height50,
                  AppButton(
                    text: 'Send',
                    onTap: () {
                      Get.to(() => CreatepassView());
                    },
                  ),
                  AppSpacing.height20,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
