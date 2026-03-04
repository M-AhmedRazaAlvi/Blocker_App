import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class AppSnakbar {
  static final snackBarKey = GlobalKey<ScaffoldMessengerState>();
  static void showSnackBar(
    String? message, {
    bool isError = false,
    Duration? displayDuration,
  }) {
    showTopSnackBar(
      Overlay.of(Get.overlayContext ?? Get.context!),
      isError
          ? CustomSnackBar.error(
              message: message ?? "An error occurred",
              backgroundColor: Color(0xFFE31D1C),
            )
          : CustomSnackBar.success(
              message: message ?? "Success",
              backgroundColor: Color(0xFF00BD48),
            ),
      displayDuration: displayDuration ?? const Duration(seconds: 3),
      snackBarPosition: SnackBarPosition.top,
    );
  }
}
