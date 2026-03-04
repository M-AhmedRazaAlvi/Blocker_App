import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_background.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_richtext.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_decoration.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/continue/view/continue_view.dart';
import 'package:pblocker/module/your%20result/controller/yourresult_cont.dart';

class YourresultView extends StatelessWidget {
  YourresultView({super.key});
  final cont = Get.put(YourresultCont());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSpacing.height20,
            AppButton(
              text: 'Continue',
              onTap: () {
                Get.to(() => ContinueView());
              },
            ),
            AppSpacing.height30,
          ],
        ),
      ),
      body: AppBackground(
        child: Padding(
          padding: EdgeInsets.only(top: 20.0.h, left: 24.0.w, right: 24.0.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    AppSpacing.height20,
                    AppText(
                      text: 'Your Results',
                      style: AppFontSize.size20W500(),
                    ),
                    Obx(() => scoreLine(cont.progressValue.value)),
                    AppRichText(
                      parts: [
                        TextPart(
                          text: "Your answers indicate a ",
                          style: AppFontSize.size18W500().copyWith(
                            color: AppColor.grey,
                          ),
                        ),
                        TextPart(
                          text: 'moderate dependency',
                          style: AppFontSize.size18W500().copyWith(
                            color: AppColor.yellow,
                          ),
                        ),
                        TextPart(
                          text: " on pornography.",
                          style: AppFontSize.size18W500().copyWith(
                            color: AppColor.grey,
                          ),
                        ),
                      ],
                    ),
                    AppText(
                      text: 'This is an indication only',
                      style: AppFontSize.size16W500(),
                      decoratio: TextDecoration.lineThrough,
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: ListView.builder(
                  itemCount: cont.resultPoints.length,
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = cont.resultPoints[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        gradient: AppColor.primaryGradient,
                        borderRadius: BorderRadius.circular(
                          AppDecoration.radius17,
                        ),
                      ),
                      child: Padding(
                        padding: AppSpacing.padding10,
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                width: 20.0.w,
                                decoration: BoxDecoration(
                                  color: index == 3
                                      ? Colors.green
                                      : AppColor.yellow,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              AppSpacing.width10,
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10.0.h,
                                  ),
                                  child: ListTile(
                                    minVerticalPadding: 0.0,
                                    minLeadingWidth: 0.0,
                                    contentPadding: EdgeInsets.zero,
                                    title: AppText(
                                      text: '${item['title']}',
                                      color: AppColor.white,
                                      style: AppFontSize.size18W500(),
                                    ),
                                    subtitle: AppText(
                                      color: AppColor.white.withValues(
                                        alpha: 0.7,
                                      ),
                                      text: '${item['subtitle']}',
                                      style: AppFontSize.size14W600(),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget scoreLine(double progress) {
  return Column(
    children: [
      LayoutBuilder(
        builder: (context, constraints) {
          final barWidth = constraints.maxWidth;
          double dotPosition = barWidth * progress;
          if (dotPosition < 12) dotPosition = 12;
          if (dotPosition > barWidth - 12) dotPosition = barWidth - 12;

          return Stack(
            alignment: Alignment.centerLeft,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 18.0.h,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                          bottomLeft: Radius.circular(50),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(height: 18.0.h, color: Colors.yellow),
                  ),
                  Expanded(
                    child: Container(
                      height: 18.0.h,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(50),
                          bottomRight: Radius.circular(50),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOut,
                left: dotPosition - 12,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ],
  );
}
