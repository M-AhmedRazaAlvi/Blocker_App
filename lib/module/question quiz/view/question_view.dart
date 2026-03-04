import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/load%20result/view/loadresult_view.dart';
import 'package:pblocker/module/question%20quiz/controller/question_cont.dart';
import 'package:pblocker/module/question%20quiz/model/data.dart';

class QuestionView extends StatefulWidget {
  const QuestionView({super.key});

  @override
  State<QuestionView> createState() => _QuestionViewState();
}

class _QuestionViewState extends State<QuestionView> {
  final cont = Get.put(QuestionCont());
  bool hasShownAgePicker = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (cont.selectedIndex.value >= 0) {
          cont.goBack();
        }
      },
      child: Scaffold(
        bottomNavigationBar: SafeArea(
          child: Obx(() {
            final isLast = cont.selectedIndex.value == questionTile.length - 1;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppButton(
                  width: isLast ? 180.0.w : 150.0.w,
                  text: isLast ? 'See your Result' : 'Next',
                  onTap: () {
                    if (isLast) {
                      Get.to(() => LoadresultView());
                    } else {
                      hasShownAgePicker = false;
                      cont.onNext();
                    }
                  },
                ),
                AppSpacing.height30,
              ],
            );
          }),
        ),
        body: GestureDetector(
          child: SafeArea(
            child: Obx(() {
              final question = questionTile[cont.selectedIndex.value];

              if (question.options.isEmpty && !hasShownAgePicker) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  hasShownAgePicker = true;
                  _showAgePicker(context);
                });
              }

              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(
                        questionTile.length,
                        (index) => Expanded(
                          child: ClipRRect(
                            borderRadius: index <= cont.selectedIndex.value
                                ? BorderRadiusGeometry.circular(
                                    AppDecoration.radius17,
                                  )
                                : BorderRadiusGeometry.circular(0),
                            child: AnimatedContainer(
                              color: index <= cont.selectedIndex.value
                                  ? Color(0xFFFF4A91)
                                  : AppColor.grey.withValues(alpha: 0.2),
                              duration: const Duration(milliseconds: 300),
                              height: 12.0.h,
                            ),
                          ),
                        ),
                      ),
                    ),
                    AppSpacing.height20,
                    if (cont.selectedIndex.value > 0)
                      IconButton(
                        onPressed: () {
                          cont.goBack();
                          hasShownAgePicker = false;
                        },
                        iconSize: 32.0.sp,
                        icon: const Icon(Icons.arrow_back_ios),
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerLeft,
                      ),
                    AppSpacing.height10,
                    AppText(
                      text: "Question ${cont.selectedIndex.value + 1}",
                      style: AppFontSize.size20W500(),
                    ),
                    AppText(
                      text: question.question,
                      style: AppFontSize.size18W500(),
                      color: AppColor.grey,
                    ),
                    AppSpacing.height30,

                    if (question.options.isEmpty)
                      Obx(
                        () => Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText(
                                  text: cont.selectedAge.value == 0
                                      ? "Tap to select your age"
                                      : "Age: ${cont.selectedAge.value} years",
                                  style: AppFontSize.size20W500(),
                                ),
                                AppText(
                                  text: cont.selectedAge.value == 0
                                      ? "Select Age"
                                      : "Change Age",
                                  style: AppFontSize.size20W500(),
                                  onTap: () => _showAgePicker(context),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    else
                      ...List.generate(question.options.length, (i) {
                        final isSelected = cont.selectedAnswerIndex.value == i;
                        return GestureDetector(
                          onTap: () => cont.selectAnswer(i),
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.0.w,
                              vertical: 10.0.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppDecoration.radius17,
                              ),
                              gradient: isSelected
                                  ? AppColor.primaryGradient
                                  : AppColor.primaryGradient.withOpacity(0.5),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? AppColor.white
                                        : AppColor.white.withValues(alpha: 0.3),
                                  ),
                                  child: Center(
                                    child: AppText(text: '${i + 1}'),
                                  ),
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: AppText(
                                    text: question.options[i],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.start,
                                    color: isSelected
                                        ? AppColor.white
                                        : AppColor.white.withValues(alpha: 0.8),
                                    style: AppFontSize.size20W500().copyWith(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  void _showAgePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        height: 300,
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            Expanded(
              child: Obx(() {
                return CupertinoPicker(
                  scrollController: FixedExtentScrollController(
                    initialItem: cont.selectedAge.value == 0
                        ? 0
                        : cont.selectedAge.value - 12,
                  ),
                  itemExtent: 40,
                  magnification: 1.1,
                  useMagnifier: true,
                  onSelectedItemChanged: (index) {
                    cont.setAge(12 + index);
                  },
                  children: List.generate(
                    69,
                    (i) => Center(
                      child: Text(
                        "${12 + i}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
