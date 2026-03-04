import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/login/view/login_view.dart';
import 'package:pblocker/module/otp/controller/otp_cont.dart';
import 'package:pinput/pinput.dart';

class OtpView extends StatelessWidget {
  OtpView({super.key});
  final cont = Get.put(OtpCont());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(
              text: 'Verify',
              onTap: () {
                Get.offAll(() => LoginView());
              },
            ),
            AppSpacing.height30,
          ],
        ),
      ),
      appBar: CustomAppbar(),
      body: Padding(
        padding: AppSpacing.globalPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(text: 'OTP', style: AppFontSize.size26W500()),
            AppSpacing.height50,
            AppText(
              text: 'Enter The OTP Send To **********',
              style: AppFontSize.size16W500(),
              color: AppColor.grey,
            ),
            AppSpacing.height50,
            Pinput(
              controller: cont.pin,
              keyboardType: TextInputType.number,
              length: 4,

              autofocus: true,
              cursor: Container(
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(50),
                ),
                width: 5.0.w,
                height: 43.0.h,
              ),

              toolbarEnabled: true,
              defaultPinTheme: PinTheme(
                height: 83.0.h,
                width: 72.0.w,
                textStyle: AppFontSize.size38W500().copyWith(
                  color: AppColor.primary,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.primary),
                  borderRadius: BorderRadius.circular(AppDecoration.radius17),
                ),
              ),

              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              onChanged: (value) {},
              onCompleted: (pin) {},
            ),
          ],
        ),
      ),
    );
  }
}
