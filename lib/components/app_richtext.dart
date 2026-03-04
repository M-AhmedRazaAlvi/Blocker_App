import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AppRichText extends StatelessWidget {
  final List<TextPart> parts;
  final TextAlign textAlign;

  const AppRichText({
    super.key,
    required this.parts,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: parts.map((part) {
          return TextSpan(
            text: part.text,
            style: part.style,
            recognizer: part.onTap != null
                ? (TapGestureRecognizer()..onTap = part.onTap)
                : null,
          );
        }).toList(),
      ),
    );
  }
}

class TextPart {
  final String text;
  final TextStyle? style;
  final VoidCallback? onTap;

  const TextPart({required this.text, this.style, this.onTap});
}
