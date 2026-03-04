import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/app_textfield.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/block%20list/controller/block_list_cont.dart';

class BlockListView extends StatelessWidget {
  BlockListView({super.key});

  final cont = Get.put(BlockListCont());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: CustomAppbar(text: 'Block List', centerTitle: false, automaticallyImplyLeading: false),
        body: Padding(
          padding: AppSpacing.globalPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              AppSpacing.height20,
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
              AppSpacing.height20,
              AppTextfield(
                hintText: "Search...",
                controller: cont.searchController,
                onChange: (value) => cont.setSearch(value),
                prefixIconPadding: AppSpacing.globalPadding,
                borderRadius: BorderRadius.circular(50),
                prefixIcon: SizedBox(
                  child: Image.asset(AppImage.searchIcon, fit: BoxFit.cover, height: 20.0.h, width: 20.0.w),
                ),
                fillColor: Colors.white,
                borderColor: AppColor.greyA9A,
              ),
              AppSpacing.height15,
            ],
          ),
        ),
        floatingActionButton: Container(
          width: 60.0.w,
          height: 60.0.h,
          decoration: BoxDecoration(shape: BoxShape.circle, gradient: AppColor.primaryGradient),
          child: Center(
            child: Center(child: Icon(Icons.add, color: AppColor.white)),
          ),
        ),
      );
    });
  }
}
