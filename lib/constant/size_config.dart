import 'package:flutter/material.dart';

class SizeConfig {
  static double screenWidth = 0;
  static double screenHeight = 0;
  static const double referenceWidth = 430.0;

  static const double referenceHeight = 932.0;
  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;
  }

  static double scaledFontSize(double fontSize) {
    return (fontSize / referenceWidth) * screenWidth;
  }

  static double scaledHeight(double height) {
    return (height / referenceHeight) * screenHeight;
  }

  static double scaledWidth(double width) {
    return (width / referenceWidth) * screenWidth;
  }
}

extension ResponsiveDimension on double {
  double get h => SizeConfig.scaledHeight(this);
  double get sp => SizeConfig.scaledFontSize(this);
  double get w => SizeConfig.scaledWidth(this);
}
