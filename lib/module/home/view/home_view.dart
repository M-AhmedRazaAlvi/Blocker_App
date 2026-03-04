import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/home/controller/home_cont.dart';

import '../../progress/progress_view/progress_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final cont = Get.put(HomeCont());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        drawer: Drawer(),
        appBar: CustomAppbar(
          actions: [
            Container(
              padding: AppSpacing.hzn20 + AppSpacing.vtc10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDecoration.radius11),
                border: Border.all(color: AppColor.black),
              ),
              child: Row(
                children: [
                  Image.asset(AppImage.signalIcon, width: 24.0.w, height: 20.0.h, fit: BoxFit.cover),
                  AppSpacing.width20,
                  Image.asset(AppImage.billIcon, width: 21.0.w, height: 19.0.h, fit: BoxFit.cover),
                ],
              ),
            ),
          ],
          leading: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              borderRadius: BorderRadius.circular(30),
              child: Center(
                child: Image.asset(AppImage.drawer, width: 32.0.w, height: 32.0.h, fit: BoxFit.contain),
              ),
            ),
          ),
        ),
        body: Padding(
          padding: AppSpacing.globalPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDecoration.radius17),
                  border: Border.all(color: AppColor.grey8E8, width: 2),
                ),
                child: Row(
                  children: List.generate(cont.modes.length, (index) {
                    final isSelected = cont.selectedMode.value == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => cont.selectMode(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 44.0.h,
                          decoration: BoxDecoration(
                            gradient: isSelected ? AppColor.primaryGradient : null,
                            borderRadius: BorderRadius.circular(AppDecoration.radius14),
                          ),
                          alignment: Alignment.center,
                          child: AppText(
                            text: cont.modes[index],
                            style: AppFontSize.size16W600(),
                            color: isSelected ? Colors.white : AppColor.grey,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Center(
                child: AppText(
                  text: 'Porn Blocker is on',
                  color: AppColor.greyDCD,
                  textAlign: TextAlign.center,
                  style: AppFontSize.size13W500(),
                ),
              ),
              AppText(text: "Advanced Blocking", style: AppFontSize.size20W500()),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDecoration.radius17),
                  border: Border.all(color: AppColor.grey8E8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: List.generate(
                      cont.features.length,
                      (index) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  cont.toggles[index] = !cont.toggles[index];
                                  cont.update();
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: AppText(
                                        text: cont.features[index],
                                        color: Color(0xFF121826),
                                        style: AppFontSize.size13W500(),
                                      ),
                                    ),
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 250),
                                      width: 42.0.w,
                                      height: 22.0.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        gradient: cont.toggles[index]
                                            ? AppColor.primaryGradient
                                            : LinearGradient(colors: [Colors.grey.shade300, Colors.grey.shade200]),
                                      ),
                                      child: AnimatedAlign(
                                        duration: const Duration(milliseconds: 250),
                                        alignment: cont.toggles[index] ? Alignment.centerRight : Alignment.centerLeft,
                                        child: Container(
                                          width: 18.0.w,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: cont.toggles[index]
                                                ? LinearGradient(colors: [Colors.white, Colors.white])
                                                : AppColor.primaryGradient,
                                            boxShadow: [
                                              BoxShadow(color: Colors.black26, blurRadius: 3, offset: Offset(0, 1)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {},
                              child: Icon(Icons.more_vert, size: 22, color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              AppText(text: "Performance :", style: AppFontSize.size20W500(), gradient: AppColor.primaryGradient),
              GestureDetector(
                onTap: () {
                  Get.to(() => ProgressView());
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppColor.primaryGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(text: "Goal streak", style: AppFontSize.size14W400(), color: AppColor.white),
                          AppSpacing.height05,
                          AppText(text: "10 days in a row", style: AppFontSize.size18W700(), color: AppColor.white),
                        ],
                      ),
                      Row(
                        children: List.generate(20, (index) {
                          bool isCompleted = index < 10;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Container(
                              width: 4,
                              height: 14,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: isCompleted ? AppColor.yellowE4B : AppColor.white,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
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
