import 'package:flutter/material.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final FontWeight? weight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoratio;
  final void Function()? onTap;
  final Gradient? gradient;

  const AppText({
    super.key,
    required this.text,
    this.style,
    this.weight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoratio,
    this.onTap,
    this.gradient = AppColor.primaryGradient,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? AppFontSize.size20W500();
    final effectiveStyle = (color != null)
        ? baseStyle.copyWith(
            color: color,
            fontWeight: weight,
            decoration: decoratio,
          )
        : baseStyle.copyWith(
            foreground: Paint()
              ..shader = gradient!.createShader(
                const Rect.fromLTWH(0, 0, 200, 70),
              ),
            fontWeight: weight,
            decoration: decoratio,
          );

    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: effectiveStyle,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }
}
