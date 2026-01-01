import 'package:fake_store_api/core/constants/app_colors.dart';
import 'package:fake_store_api/core/constants/app_fonts.dart';
import 'package:fake_store_api/core/utils/extensions/space_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.hint,
    this.maxLines,
    this.maxNumber,
    this.controller,
    this.isOutlineBorder = true,
    this.labelText,
    this.prefixIcon,
    this.hintColor = inputHintClr,
    this.bgColor,
    this.borderClr = strokeClr,
    this.style,
    this.textFieldHeight,
    this.borderRadius,
    this.suffixText,
    this.prefixText,
    this.suffixIcon,
    this.suffixStyle,
    this.onChanged,
    this.focusNode,
    this.isLightbackground = true,
    this.readOnly = false,
    this.disabled = false,
    this.isCapitalNot = false,
    this.obscureText = false,
    this.onTap,
    this.isRequired = false,
    this.keyboardType,
    this.textAlign,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.child,
    this.isDropDown = false,
    this.helperTextColor = inputHintClr,
    this.helperText,
    this.autofocus = false,
    this.labelFamily = inter4Regular,
    this.labelSize = 12,
    this.controllerTextClr,
  });

  final String? hint, labelText, suffixText, helperText, prefixText;
  final TextEditingController? controller;
  final bool isOutlineBorder, obscureText, isCapitalNot;
  final int? maxLines, maxNumber;
  final Color? bgColor, borderClr, hintColor, helperTextColor;
  final Widget? prefixIcon, suffixIcon;
  final TextStyle? style, suffixStyle;
  final double? borderRadius, textFieldHeight;
  final FocusNode? focusNode;
  final Color? controllerTextClr;

  // new added style
  final String labelFamily;
  final double labelSize;

  final void Function(String)? onChanged;
  final void Function()? onTap;
  final TextInputType? keyboardType;

  final bool readOnly,
      disabled,
      isDropDown,
      isRequired,
      isLightbackground,
      autofocus;

  final TextAlign? textAlign;
  final TextInputAction textInputAction;
  final String? Function(String? value)? validator;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return onTap != null || isDropDown
        ? InkWell(
            onTap: disabled ? null : onTap,
            child: IgnorePointer(ignoring: true, child: buildBtn()),
          )
        : buildBtn();
  }

  Widget buildBtn() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText?.isNotEmpty == true) 6.hBox,
        if (labelText?.isNotEmpty == true)
          Text.rich(
            TextSpan(
              text: labelText,
              children: isRequired
                  ? <InlineSpan>[
                      const TextSpan(
                        text: ' *',
                        style: TextStyle(
                          color: Colors.red,
                          fontFamily: inter4Regular,
                        ),
                      ),
                    ]
                  : null,
              style: TextStyle(
                fontFamily: labelFamily,
                color: primaryBlackClr,
                fontSize: labelSize,
              ),
            ),
          ),
        Padding(
          padding: EdgeInsets.only(top: 6, bottom: 12),
          child:
              child ??
              TextFormField(
                autofocus: autofocus,
                onTapOutside: (event) =>
                    FocusManager.instance.primaryFocus?.unfocus(),
                focusNode: focusNode,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(
                    keyboardType == TextInputType.phone ||
                            keyboardType == TextInputType.number
                        ? maxNumber ?? 10
                        : (maxLines == null ? 50 : 300),
                  ),
                ],
                textCapitalization: isCapitalNot
                    ? TextCapitalization.none
                    : TextCapitalization.sentences,
                validator: validator,
                controller: controller,
                maxLines: obscureText ? 1 : maxLines,
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: inter4Regular,
                  color:
                      controllerTextClr ??
                      (isLightbackground ? Colors.black : Colors.white),
                ),
                onChanged: onChanged,
                enabled: true,
                keyboardType: keyboardType,
                readOnly: onTap != null ? true : (readOnly || disabled),
                textAlign: textAlign ?? TextAlign.start,
                cursorColor: isLightbackground ? Colors.black : Colors.white,
                obscureText: obscureText,
                textInputAction: textInputAction,
                decoration: InputDecoration(
                  fillColor: disabled
                      ? Colors.grey.withValues(alpha: 0.15)
                      : bgColor ?? Colors.white,
                  helperText: helperText,
                  helperMaxLines: 3,
                  helperStyle: TextStyle(fontSize: 11, color: helperTextColor),
                  filled: disabled || (bgColor == null ? false : true),
                  hintText: hint,
                  suffixText: suffixText,
                  suffixStyle: suffixStyle,
                  prefixText: prefixText,
                  prefixIcon: prefixIcon != null
                      ? Padding(
                          padding: EdgeInsets.only(
                            left: 15,
                            right: 0,
                            top: 0,
                            bottom: 0,
                          ),
                          child: prefixIcon,
                        )
                      : null,
                  suffixIcon: isDropDown
                      ? const Icon(Icons.keyboard_arrow_down_rounded)
                      : suffixIcon,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: setBorder(
                    borderClr: borderClr,
                    borderRadius: borderRadius,
                  ),
                  enabledBorder: setBorder(
                    borderClr: borderClr,
                    borderRadius: borderRadius,
                  ),
                  focusedBorder: setBorder(
                    borderClr: borderClr,
                    borderRadius: borderRadius,
                  ),
                  errorBorder: setBorder(
                    borderClr: Colors.redAccent,
                    borderRadius: borderRadius,
                  ),
                  focusedErrorBorder: setBorder(
                    borderClr: Colors.redAccent,
                    borderRadius: borderRadius,
                  ),
                  errorStyle: TextStyle(
                    fontFamily: inter4Regular,
                    fontSize: 11,
                  ),
                  hintStyle: TextStyle(
                    fontFamily: inter4Regular,
                    fontSize: 12,
                    color: hintColor,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: ((maxLines ?? 1) > 1) ? 16 : 2,
                  ),
                ),
              ),
        ),
      ],
    );
  }
}

InputBorder? setBorder({Color? borderClr, double? borderRadius}) {
  return borderClr == null
      ? null
      : OutlineInputBorder(
          borderSide: BorderSide(color: borderClr),
          borderRadius: BorderRadius.circular(borderRadius ?? 4),
        );
}
