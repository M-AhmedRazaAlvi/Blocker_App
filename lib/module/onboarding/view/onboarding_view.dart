import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_loading.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/onboarding/controller/onbording_cont.dart';

class OnboardingView extends StatelessWidget {
  final cont = Get.put(OnboardingController());
  OnboardingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: SvgPicture.asset(AppImage.onbording, fit: BoxFit.cover),
          ),
          Obx(
            () => cont.isLoading.value
                ? Positioned(
                    bottom: 120.0.h,
                    left: 0.0,
                    right: 0.0,
                    child: const LoadingWidget(),
                  )
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}
