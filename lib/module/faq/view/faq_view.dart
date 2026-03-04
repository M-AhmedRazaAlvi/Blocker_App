import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/faq/controller/faq_controller.dart';

import '../../../components/app_textfield.dart';
import '../../../constant/app_image.dart';

class FAQView extends StatelessWidget {
  FAQView({super.key});

  final FAQController cont = Get.put(FAQController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(text: "FAQ"),
      body: Padding(
        padding: AppSpacing.globalPadding,
        child: Column(
          children: [
            AppTextfield(
              hintText: "Search...",
              controller: cont.searchController,
              onChange: (value) => () {},
              prefixIconPadding: AppSpacing.globalPadding,
              borderRadius: BorderRadius.circular(12),
              prefixIcon: SizedBox(
                child: Image.asset(AppImage.searchIcon, fit: BoxFit.cover, height: 20.0.h, width: 20.0.w),
              ),
              fillColor: Colors.white,
              borderColor: AppColor.greyA9A,
            ),
            AppSpacing.height20,
            Expanded(
              child: Obx(() {
                // 👇 Use unique key to force rebuild when index changes
                return ListView.separated(
                  key: ValueKey(cont.expandedIndex.value),
                  itemCount: cont.filteredFaqs.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = cont.filteredFaqs[index];
                    final bool isExpanded = cont.expandedIndex.value == index;
                    return Obx(() {
                      final isExpandedInner = cont.expandedIndex.value == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isExpandedInner ? AppColor.grey5F9 : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isExpandedInner ? AppColor.primary : AppColor.grey2B2, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () => cont.toggleExpanded(index),
                              borderRadius: BorderRadius.circular(12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.question,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: isExpandedInner ? Colors.blue : Colors.black,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    isExpandedInner ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                    size: 28,
                                    color: isExpandedInner ? Colors.blue : Colors.grey[700],
                                  ),
                                ],
                              ),
                            ),
                            AnimatedCrossFade(
                              firstChild: const SizedBox.shrink(),
                              secondChild: Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(item.answer, style: const TextStyle(color: Colors.black87)),
                              ),
                              crossFadeState: isExpandedInner ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                              duration: const Duration(milliseconds: 250),
                            ),
                          ],
                        ),
                      );
                    });
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
