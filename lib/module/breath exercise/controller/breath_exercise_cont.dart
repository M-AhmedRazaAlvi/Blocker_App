import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_button.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';
import 'package:pblocker/module/bottom%20nav%20bar/controller/bottom_nav_bar_cont.dart';
import 'package:pblocker/module/bottom%20nav%20bar/view/bottom_nav_bar.dart';
import 'package:pblocker/module/setting/view/setting_view.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class BreatheController extends GetxController {
  final int totalTimeSecondsDefault = 120;
  final int breathTimeMillisecondsDefault = 5500;

  late RxInt time;
  late RxInt breathTime;
  late int initBreathTime;

  RxBool breathIn = true.obs;
  RxBool isRunning = false.obs;

  Timer? _timer;
  Timer? _breathTimer;

  bool soundOn = true;
  bool hideTimer = false;
  bool hideBreathBar = false;

  String get timeString {
    final minutes = (time.value ~/ 60).toString().padLeft(2, '0');
    final seconds = (time.value % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    WakelockPlus.enable();
    time = totalTimeSecondsDefault.obs;
    initBreathTime = breathTimeMillisecondsDefault;
    breathTime = initBreathTime.obs;
    super.onInit();
  }

  @override
  void onClose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    stopAll();
    WakelockPlus.disable();
    super.onClose();
  }

  void startExercise() {
    if (isRunning.value) return;
    isRunning.value = true;
    _startMainTimer();
    _startBreathingCycle();
  }

  void stopAll() {
    _timer?.cancel();
    _breathTimer?.cancel();
    isRunning.value = false;
  }

  void handleExit({bool startAfterYes = false}) {
    stopAll();
    isRunning.value = false;
    breathIn.value = true;
    breathTime.value = initBreathTime;
    time.value = totalTimeSecondsDefault;
    _showRelaxBottomSheet(startAfterYes: startAfterYes);
  }

  void _startMainTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (time.value > 0) {
        time.value--;
      } else {
        handleExit();
      }
    });
  }

  void _startBreathingCycle() {
    _breathTimer = Timer.periodic(const Duration(milliseconds: 100), (
      timer,
    ) async {
      if (breathTime.value <= 0) {
        breathIn.value = !breathIn.value;
        breathTime.value = initBreathTime;

        if (soundOn) {
          final player = AudioPlayer();
          await player.play(AssetSource('sound/song.mp3'));
        }
      } else {
        breathTime.value -= 100;
      }
    });
  }

  void _showRelaxBottomSheet({bool startAfterYes = false}) {
    Get.bottomSheet(
      Controll(
        onYesPressed: () {
          Get.back();
          startExercise();
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}

class Controll extends StatelessWidget {
  final VoidCallback? onYesPressed;
  const Controll({super.key, this.onYesPressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppSpacing.globalPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppSpacing.height20,
            Row(
              children: [
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            AppSpacing.height20,
            AppText(
              text: 'Are You In control of Your Temptations?',
              textAlign: TextAlign.center,
              style: AppFontSize.size24W700(),
            ),
            AppSpacing.height50,
            AppButton(
              width: double.infinity,
              text: 'Yes',
              onTap: () {
                final cont = Get.find<BottomNavBarCont>();
                cont.selectedIndex.value = 3;
                Get.offAll(() => BottomNavBar(index: 3));
              },
            ),
            AppSpacing.height20,
            AppButton(width: double.infinity, text: 'No', onTap: onYesPressed),
            AppSpacing.height10,
          ],
        ),
      ),
    );
  }
}
