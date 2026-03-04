import 'package:flutter/material.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/size_config.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    this.width,
    this.onTap,
    this.gradient,
    this.backgroundColor,
    this.textColor,
    this.borderRadius, // 🔹 new parameter
  });

  final String text;
  final double? width;
  final void Function()? onTap;
  final Gradient? gradient;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius; // 🔹 allows custom radius

  @override
  Widget build(BuildContext context) {
    final double effectiveRadius = borderRadius ?? 12.0; // default if not provided

    return InkWell(
      borderRadius: BorderRadius.circular(effectiveRadius),
      onTap: onTap,
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 12.0.w),
          width: width ?? 200.0.w,
          decoration: BoxDecoration(
            gradient: gradient ?? (backgroundColor == null ? AppColor.primaryGradient : null),
            color: backgroundColor, // solid color if gradient is not used
            borderRadius: BorderRadius.circular(effectiveRadius),
          ),
          child: AppText(
            text: text,
            color: textColor ?? AppColor.white,
            textAlign: TextAlign.center,
            style: AppFontSize.size18W500(),
          ),
        ),
      ),
    );
  }
}
