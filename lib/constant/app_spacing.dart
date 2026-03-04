import 'package:flutter/material.dart';
import 'package:pblocker/constant/size_config.dart';

abstract class AppSpacing {
  //Global
  static EdgeInsets get globalPadding => EdgeInsets.only(top: 20.0.h, bottom: 20.0.h, left: 24.0.w, right: 24.0.w);
  static EdgeInsets get padding10 => EdgeInsets.all(10.0.w);
  static EdgeInsets get padding20 => EdgeInsets.all(20.0.w);
  static EdgeInsets get padding30 => EdgeInsets.all(30.0.w);
  static EdgeInsets get padding40 => EdgeInsets.all(40.0.w);
  static EdgeInsets get padding50 => EdgeInsets.all(50.0.w);

  static SizedBox get height05 => SizedBox(height: 5.0.h);
  static SizedBox get height01 => SizedBox(height: 1.0.h);

  static SizedBox get height10 => SizedBox(height: 10.0.h);

  static SizedBox get height15 => SizedBox(height: 15.0.h);

  static SizedBox get height20 => SizedBox(height: 20.0.h);

  static SizedBox get height25 => SizedBox(height: 25.0.h);

  static SizedBox get height30 => SizedBox(height: 30.0.h);

  static SizedBox get height50 => SizedBox(height: 50.0.h);
  static SizedBox get height100 => SizedBox(height: 100.0.h);

  static EdgeInsets get hzn05 => EdgeInsets.symmetric(horizontal: 5.0.w);

  static EdgeInsets get hzn10 => EdgeInsets.symmetric(horizontal: 10.0.w);

  static EdgeInsets get hzn15 => EdgeInsets.symmetric(horizontal: 15.0.w);

  static EdgeInsets get hzn20 => EdgeInsets.symmetric(horizontal: 20.0.w);

  static EdgeInsets get hzn25 => EdgeInsets.symmetric(horizontal: 25.0.w);

  static EdgeInsets get hzn30 => EdgeInsets.symmetric(horizontal: 30.0.w);
  static EdgeInsets get vtc6 => EdgeInsets.symmetric(vertical: 6.0.h);
  static EdgeInsets get vtc8 => EdgeInsets.symmetric(vertical: 8.0.h);
  static EdgeInsets get vtc10 => EdgeInsets.symmetric(vertical: 10.0.h);
  static EdgeInsets get vtc12 => EdgeInsets.symmetric(vertical: 12.0.h);

  //Width
  static SizedBox get width05 => SizedBox(width: 5.0.w);

  static SizedBox get width10 => SizedBox(width: 10.0.w);

  static SizedBox get width15 => SizedBox(width: 15.0.w);

  static SizedBox get width20 => SizedBox(width: 20.0.w);

  static SizedBox get width25 => SizedBox(width: 25.0.w);

  static SizedBox get width30 => SizedBox(width: 30.0.w);
}
