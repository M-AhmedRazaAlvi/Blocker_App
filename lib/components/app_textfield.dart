import 'package:flutter/material.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/size_config.dart';

class AppTextfield extends StatefulWidget {
  final String? hintText;
  final String? labelText;
  final TextStyle? hintStyle;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final bool isPasswordField;
  final EdgeInsets? prefixIconPadding;
  final EdgeInsets? contentPadding;
  final FormFieldValidator<String>? validator;
  final bool readOnly;
  final bool enabled;
  final bool isShadow;
  final TextInputType? keyboardType;
  final Color textColor, fillColor;
  final Color? borderColor;
  final Color? prefixIconBackgroundColor;
  final Color? suffixIconBackgroundColor;
  final Color? suffixIconColor;
  final Widget? prefixIcon;
  final String? suffixIcon;
  final VoidCallback? onSuffixTap, onTap;
  final VoidCallback? onPrefixTap, onPress;
  final TextAlign? textAlign;
  final InputBorder? textFieldBorder;
  final Function(String value)? onChange;
  final TextCapitalization textCapitalization;
  final int maxLines;
  final int minLines;
  final bool isRequiredField;
  final int? maxLength;
  final bool isRemoveFocus;
  final bool isDense;
  final BorderRadius? borderRadius;
  final AutovalidateMode autovalidateMode;
  final bool autofocus;
  const AppTextfield({
    super.key,
    this.hintText,
    this.labelText,
    this.controller,
    this.isPasswordField = false,
    this.validator,
    this.readOnly = false,
    this.enabled = true,
    this.keyboardType,
    this.textColor = AppColor.black,
    this.suffixIcon,
    this.onSuffixTap,
    this.textAlign,
    this.textFieldBorder,
    this.onChange,
    this.textCapitalization = TextCapitalization.sentences,
    this.fillColor = AppColor.transparent,
    this.borderColor,
    this.maxLines = 1,
    this.prefixIcon,
    this.onTap,
    this.isShadow = false,
    this.isRequiredField = true,
    this.maxLength,
    this.isRemoveFocus = true,
    this.suffixIconBackgroundColor,
    this.borderRadius,
    this.prefixIconPadding,
    this.prefixIconBackgroundColor,
    this.onPrefixTap,
    this.contentPadding,
    this.onPress,
    this.focusNode,
    this.minLines = 1,
    this.hintStyle,
    this.isDense = false,
    this.suffixIconColor,
    this.autofocus = false,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });
  @override
  State<AppTextfield> createState() => _AppTextfieldState();
}

class _AppTextfieldState extends State<AppTextfield> {
  bool _hidePassword = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6.0, bottom: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.labelText != null && widget.labelText!.isNotEmpty) ...[
            AppText(text: widget.labelText.toString(), style: AppFontSize.size16W500()),
            const SizedBox(height: 6),
          ],
          TextFormField(
            onTap: widget.onTap,

            onTapOutside: widget.isRemoveFocus
                ? (e) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  }
                : null,
            cursorColor: widget.textColor,
            style: TextStyle(fontSize: 12.0.sp, fontWeight: FontWeight.w400),
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            controller: widget.controller,
            onChanged: widget.onChange,
            maxLength: widget.maxLength,
            textCapitalization: widget.textCapitalization,
            textAlign: widget.textAlign ?? TextAlign.start,
            keyboardType: widget.keyboardType,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            validator:
                widget.validator ??
                (value) =>
                    value!.trim().isEmpty && widget.isRequiredField ? "${widget.hintText ?? ''} is required" : null,
            obscureText: widget.isPasswordField ? _hidePassword : false,
            autovalidateMode: widget.autovalidateMode,
            autofocus: widget.autofocus,
            decoration: InputDecoration(
              isCollapsed: false,
              errorStyle: TextStyle(fontSize: 14.0.sp, color: AppColor.red),
              isDense: widget.isDense,
              contentPadding: widget.contentPadding ?? const EdgeInsets.symmetric(vertical: 4.0, horizontal: 10.0),
              prefixIcon: widget.prefixIcon != null
                  ? Padding(
                      padding: widget.prefixIconPadding ?? const EdgeInsets.all(5.0),
                      child: InkWell(
                        onTap: widget.onPrefixTap,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 18.0,
                          height: 18.0,
                          decoration: BoxDecoration(
                            color: widget.prefixIconBackgroundColor,
                            borderRadius: BorderRadius.circular(9.0),
                          ),
                          child: widget.prefixIcon,
                        ),
                      ),
                    )
                  : null,
              suffixIcon: widget.isPasswordField
                  ? _hidePasswordIcon()
                  : widget.suffixIcon != null
                  ? Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: InkWell(
                        onTap: widget.onSuffixTap,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 18.0,
                          height: 18.0,
                          decoration: BoxDecoration(
                            color: widget.suffixIconBackgroundColor,
                            borderRadius: BorderRadius.circular(9.0),
                          ),
                        ),
                      ),
                    )
                  : null,
              hintText: widget.hintText,
              hintStyle: widget.hintStyle ?? TextStyle(fontSize: 12.0.sp, fontWeight: FontWeight.w400),
              fillColor: widget.enabled ? widget.fillColor : Colors.grey.shade300,
              filled: true,
              counter: const Offstage(),
              errorBorder: _inputBorder(),
              focusedErrorBorder: _inputBorder(),
              enabledBorder: _inputBorder(),
              disabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(),
              border: _inputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hidePasswordIcon() {
    return IconButton(
      onPressed: _toggleHidePassword,
      icon: Icon(
        _hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: const Color(0xFFACB5BB),
      ),
    );
  }

  InputBorder _inputBorder() {
    return widget.textFieldBorder ??
        OutlineInputBorder(
          borderSide: BorderSide(color: widget.borderColor ?? Color(0xFF000000).withValues(alpha: 0.55), width: 1.5.sp),
          borderRadius: widget.borderRadius ?? const BorderRadius.all(Radius.circular(11.0)),
        );
  }

  void _toggleHidePassword() {
    setState(() {
      _hidePassword = !_hidePassword;
    });
  }
}
