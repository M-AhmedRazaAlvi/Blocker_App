import 'package:flutter/material.dart';
import 'package:pblocker/assets.dart';
import 'package:pblocker/constant/size_config.dart';

abstract class AppFontSize {
  static String fontFamily = Assets.fonts.sf_regular_otf;
  static TextStyle size20W500() => AppTextStyle().size20W500();
  static TextStyle size18W500() => AppTextStyle().size18W500();
  static TextStyle size12W500() => AppTextStyle().size12W500();
  static TextStyle size14W600() => AppTextStyle().size14W600();
  static TextStyle size14W400() => AppTextStyle().size14W400();
  static TextStyle size16W500() => AppTextStyle().size16W500();
  static TextStyle size38W500() => AppTextStyle().size38W500();
  static TextStyle size26W500() => AppTextStyle().size26W500();
  static TextStyle size32W700() => AppTextStyle().size32W700();
  static TextStyle size23W500() => AppTextStyle().size23W500();
  static TextStyle size13W500() => AppTextStyle().size13W500();
  static TextStyle size20W700() => AppTextStyle().size20W700();
  static TextStyle size18W700() => AppTextStyle().size18W700();
  static TextStyle size24W700() => AppTextStyle().size24W700();
  static TextStyle size16W600() => AppTextStyle().size16W600();
  static TextStyle size16W700() => AppTextStyle().size16W700();
  static TextStyle size18W600() => AppTextStyle().size18W600();
  static TextStyle size10W500() => AppTextStyle().size10W500();
  static TextStyle size11W500() => AppTextStyle().size11W500();
}

class AppTextStyle implements AppFontSize {
  TextStyle size32W700() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 32.0.sp, fontWeight: FontWeight.w700);
  TextStyle size14W400() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 14.0.sp, fontWeight: FontWeight.w400);
  TextStyle size23W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 23.0.sp, fontWeight: FontWeight.w500);
  TextStyle size38W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 38.0.sp, fontWeight: FontWeight.w500);
  TextStyle size16W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 16.0.sp, fontWeight: FontWeight.w500);
  TextStyle size26W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 26.0.sp, fontWeight: FontWeight.w500);
  TextStyle size20W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 20.0.sp, fontWeight: FontWeight.w500);
  TextStyle size18W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 18.0.sp, fontWeight: FontWeight.w500);
  TextStyle size12W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 12.0.sp, fontWeight: FontWeight.w500);
  TextStyle size14W600() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 14.0.sp, fontWeight: FontWeight.w600);
  TextStyle size13W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 13.0.sp, fontWeight: FontWeight.w500);
  TextStyle size20W700() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 20.0.sp, fontWeight: FontWeight.w700);

  TextStyle size18W700() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 18.0.sp, fontWeight: FontWeight.w700);
  TextStyle size24W700() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 24.0.sp, fontWeight: FontWeight.w700);

  TextStyle size16W600() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 16.0.sp, fontWeight: FontWeight.w600);
  TextStyle size16W700() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 16.0.sp, fontWeight: FontWeight.w700);
  TextStyle size11W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 11.0.sp, fontWeight: FontWeight.w500);
  TextStyle size10W500() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 10.0.sp, fontWeight: FontWeight.w500);
  TextStyle size18W600() =>
      TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 18.0.sp, fontWeight: FontWeight.w600);
  // TextStyle size32W700() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 32.0.sp, fontWeight: FontWeight.w700);
  // TextStyle size14W400() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 14.0.sp, fontWeight: FontWeight.w400);
  // TextStyle size23W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 23.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size38W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 38.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size16W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 16.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size26W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 26.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size20W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 20.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size18W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 18.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size12W500() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 12.0.sp, fontWeight: FontWeight.w500);
  // TextStyle size14W600() =>
  //     TextStyle(fontFamily: AppFontSize.fontFamily, fontSize: 14.0.sp, fontWeight: FontWeight.w600);
}
