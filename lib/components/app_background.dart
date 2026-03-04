import 'package:flutter/material.dart';
import 'package:pblocker/constant/app_image.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, this.child});
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImage.background),
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}
