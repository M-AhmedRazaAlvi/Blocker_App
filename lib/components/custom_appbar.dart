import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_fonts.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    this.text = '',
    this.backgroundColor = Colors.transparent,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.centerTitle,
  });
  final String text;
  final Color backgroundColor;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final bool? centerTitle;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: automaticallyImplyLeading,
      backgroundColor: backgroundColor,
      surfaceTintColor: Colors.white,
      elevation: 0,
      centerTitle: centerTitle ?? true,
      actionsPadding: EdgeInsets.only(right: 12.0),
      title: AppText(text: text, style: AppFontSize.size23W500()),
      systemOverlayStyle: backgroundColor.computeLuminance() > 0.5
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      actions: actions,
      leading: leading,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
