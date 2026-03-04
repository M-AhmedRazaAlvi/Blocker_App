import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';

import '../../../components/app_text.dart';
import '../../../constant/app_image.dart';
import '../controller/profile_cont.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  final cont = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(text: "Profile", centerTitle: false),
      body: Padding(
        padding: AppSpacing.globalPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(AppImage.profileImage, width: 55.0.w, height: 55.0.h, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(cont.name.value, style: AppFontSize.size16W600()),
                        const SizedBox(height: 4),
                        Text(cont.email.value, style: AppFontSize.size14W400()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            AppSpacing.height20,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 24.0.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDecoration.radius11),
                border: Border.all(color: AppColor.greyCBC),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(text: 'Subscription', style: AppFontSize.size16W500()),
                  AppText(text: cont.plan.value, style: AppFontSize.size16W600()),
                ],
              ),
            ),
            AppSpacing.height30,
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cont.options.length,
              separatorBuilder: (_, __) => AppSpacing.height05,
              itemBuilder: (context, index) {
                final option = cont.options[index];
                return GestureDetector(
                  onTap: option.onTap, // ✅ Now uses function from ProfileController
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.0.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          text: option.title,
                          color: option.color ?? AppColor.grey48B,
                          decoratio: option.underline ? TextDecoration.underline : null,
                          style: AppFontSize.size18W500(),
                        ),
                        if (option.icon != null) Icon(option.icon, size: 16, color: AppColor.grey48B),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
