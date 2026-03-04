import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/breath%20exercise/controller/breath_exercise_cont.dart';

class BreathExerciseView extends StatelessWidget {
  BreathExerciseView({super.key});
  final cont = Get.put(BreatheController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        cont.handleExit();
      },
      child: Obx(() {
        return Scaffold(
          body: Padding(
            padding: AppSpacing.globalPadding,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AppSpacing.height20,
                  AppText(text: 'Breathing Exercise'),
                  if (!cont.hideTimer)
                    Text(
                      cont.timeString,
                      style: const TextStyle(
                        fontSize: 42,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 280.0.w,
                        height: 280.0.h,
                        child: CircularProgressIndicator(
                          strokeWidth: 10,
                          value: cont.isRunning.value
                              ? cont.breathTime.value / cont.initBreathTime
                              : 0,
                          backgroundColor: Color(0xFF0200A4),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            cont.breathIn.value
                                ? Color(0xFFFF928E)
                                : Colors.pink,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (!cont.isRunning.value) {
                            cont.startExercise();
                          }
                        },
                        child: AnimatedContainer(
                          duration: Duration(
                            milliseconds: cont.initBreathTime ~/ 2,
                          ),
                          width: cont.isRunning.value
                              ? (cont.breathIn.value ? 220 : 150)
                              : 250.0.w,
                          height: cont.isRunning.value
                              ? (cont.breathIn.value ? 220 : 150)
                              : 250.0.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: cont.isRunning.value
                                ? RadialGradient(
                                    colors: [
                                      Colors.greenAccent,
                                      Colors.green.shade900,
                                    ],
                                  )
                                : RadialGradient(
                                    colors: [
                                      Color(0xFF0200A4).withValues(alpha: 0.4),
                                      Color(0xFF0200A4).withValues(alpha: 0.4),
                                    ],
                                  ),
                          ),
                          child: Center(
                            child: cont.isRunning.value
                                ? Text(
                                    (cont.breathIn.value ? "Inhale" : "Exhale"),
                                    style: const TextStyle(
                                      fontSize: 26,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                : Text(
                                    "Start",
                                    style: const TextStyle(
                                      fontSize: 26,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 280.0.w,
                    child: Card(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: AppText(
                              text:
                                  'Hold Your Breath And thinking All bad thoughts are gone from your mind',
                              textAlign: TextAlign.center,
                              style: AppFontSize.size16W500(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  AppSpacing.height20,
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
