import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_image.dart';
import 'package:pblocker/constant/size_config.dart';
import 'package:pblocker/module/splash/controller/splash_cont.dart';

class SplashView extends StatelessWidget {
  SplashView({super.key});
  final cont = Get.put(SplashCont());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Center(
        child: Image.asset(
          AppImage.logo,
          height: 280.0.h,
          width: 280.0.w,
          fit: BoxFit.fitHeight,
        ),
      ),
    );
  }
}
