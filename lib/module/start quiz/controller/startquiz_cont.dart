import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';

class StartquizCont extends GetxController {
  Future<bool> closeApp() async {
    return await Get.dialog<bool>(
          AlertDialog(
            backgroundColor: AppColor.white,
            title: AppText(
              text: 'Are you sure you want to exit the app?',
              textAlign: TextAlign.center,
            ),
            content: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => Get.back(result: false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Get.back(result: true),
                  child: const Text('Exit'),
                ),
              ],
            ),
          ),
        ) ??
        false;
  }
}
