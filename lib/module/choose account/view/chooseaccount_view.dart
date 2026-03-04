import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/app_textfield.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/module/choose%20account/controller/chooseaccount_cont.dart';
import 'package:pblocker/module/otp/view/otp_view.dart';
import 'package:phone_input/phone_input_package.dart';

class ChooseAccountView extends StatelessWidget {
  ChooseAccountView({super.key});
  final cont = Get.put(ChooseAccountCont());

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
                  Get.to(() => OtpView());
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
              AppText(
                text: cont.selectedAccount.value == 0
                    ? 'Email'
                    : 'Phone Number',
                style: AppFontSize.size26W500(),
              ),
              AppSpacing.height50,
              AppText(
                text: cont.selectedAccount.value == 0
                    ? "We're going to send you an email with a login link."
                    : "We're going to send you a verification code.",
                style: AppFontSize.size16W500(),
                color: AppColor.grey,
              ),
              AppSpacing.height50,
              cont.selectedAccount.value == 0
                  ? AppTextfield(
                      labelText: 'Email',
                      hintText: 'Please enter email',
                    )
                  : PhoneInput(
                      cursorColor: AppColor.primary,
                      controller: cont.phoneCont,
                      showFlagInInput: true,
                      countryCodeStyle: TextStyle(fontSize: 0.0, height: 0.0),
                      flagShape: BoxShape.rectangle,

                      countrySelectorNavigator:
                          CountrySelectorNavigator.draggableBottomSheet(
                            showCountryFlag: true,
                            showSearchInput: true,
                            borderRadius: BorderRadius.circular(15),
                            flagSize: 28,
                          ),
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 0,
                        ),
                        filled: true,
                        fillColor: AppColor.white,
                        hintText: "Type your mobile number",
                        hintStyle: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minWidth: 0,
                          minHeight: 0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColor.secondry.withValues(alpha: 0.6),
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColor.secondry.withValues(alpha: 0.6),
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColor.secondry.withValues(alpha: 0.6),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      );
    });
  }
}
