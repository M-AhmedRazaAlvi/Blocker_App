import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/subscribe%20manage/controller/subscribe_manag_cont.dart';
import 'package:pblocker/module/subscribe/controller/subscribe_cont.dart';
import 'package:pblocker/module/subscribe/view/subscribe_view.dart';

class SubscribeManageView extends StatelessWidget {
  const SubscribeManageView({super.key});

  @override
  Widget build(BuildContext context) {
    final cont = Get.put(SubscribeManagCont());
    return Obx(() {
      return Scaffold(
        appBar: CustomAppbar(
          text: 'Subscription Management',
          centerTitle: false,
        ),
        body: Padding(
          padding: AppSpacing.globalPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: List.generate(cont.plans.length, (index) {
                  return GestureDetector(
                    onTap: () {},
                    child: Card(
                      color: AppColor.white,
                      surfaceTintColor: AppColor.white,
                      margin: EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColor.grey.withValues(alpha: 0.5),
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          '${cont.plans[index]['image']}',
                                          width: 26.0.w,
                                          height: 26.0.h,
                                          fit: BoxFit.cover,
                                        ),
                                        AppSpacing.width20,
                                        AppText(
                                          text: '${cont.plans[index]['title']}',
                                          style: AppFontSize.size23W500(),
                                        ),
                                      ],
                                    ),
                                    AppText(
                                      text: '${cont.plans[index]['price']}',
                                      style: AppFontSize.size24W700(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            AppSpacing.height10,
                            AppButton(
                              text: 'Subscribe',
                              width: double.infinity,
                              onTap: () {
                                final subscribeCont = Get.put(SubscribeCont());
                                subscribeCont.setAssets(cont.assets);
                                subscribeCont.selectPlan(cont.plans[index]);
                                subscribeCont.selectedAssets.assignAll(
                                  cont.selectedAssets,
                                );
                                Get.to(() => const SubscribeView());
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
              AppText(text: 'Become Premium:'),
              AppSpacing.height10,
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
