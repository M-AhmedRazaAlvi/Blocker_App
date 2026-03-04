import 'package:flutter/material.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/app_textfield.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';

class CreatepassView extends StatelessWidget {
  const CreatepassView({super.key});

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
                    text: 'Create new Password',
                    style: AppFontSize.size23W500(),
                  ),
                  AppSpacing.height10,
                  AppText(
                    text:
                        'Your new password must be different from your previously used password.',
                    color: AppColor.grey,
                    style: AppFontSize.size14W400(),
                  ),
                  AppSpacing.height30,
                  AppTextfield(isPasswordField: true, labelText: 'Password'),
                  AppSpacing.height10,
                  AppTextfield(
                    isPasswordField: true,
                    labelText: 'Confirm Password ',
                  ),
                  AppSpacing.height50,
                  AppButton(text: 'Reset'),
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
