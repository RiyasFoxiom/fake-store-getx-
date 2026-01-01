import 'package:fake_store_api/core/constants/app_colors.dart';
import 'package:fake_store_api/core/constants/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'app_text.dart';

class AppButton extends StatelessWidget {
  const AppButton(
      {super.key,
      this.onPressed,
      required this.text,
      this.btnRadius = 4,
      this.icon,
      this.isExpand = true,
      this.isRounded = true,
      this.isFilledBtn = true,
      this.isLoaderBtn = false,
      this.minHeight,
      this.borderSideClr,
      this.btnClr = primaryClr,
      this.textClr,
      this.fontFamily = inter6SemiBold,
      this.elevation,
      this.isLightBaground = false});

  final void Function()? onPressed;
  final String text;
  final Color btnClr;
  final Color? borderSideClr, textClr;
  final Widget? icon;
  final bool isExpand, isRounded, isFilledBtn, isLoaderBtn;
  final double? minHeight;
  final double btnRadius;
  final double? elevation;
  final bool isLightBaground;
  final String fontFamily;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isExpand ? double.infinity : null,
      height: minHeight,
      child: icon == null
          ? TextButton(
              onPressed: isLoaderBtn ? null : onPressed,
              style: _buildStyle(),
              child: ButtonText(
                text: text,
                textClr: textClr ?? btnClr,
                btnClr: btnClr,
                fontFamily: fontFamily,
                isLoaderBtn: isLoaderBtn,
                isFilledBtn: isFilledBtn,
                isLightBaground: isLightBaground,
              ),
            )
          : TextButton.icon(
              onPressed: isLoaderBtn ? null : onPressed,
              style: _buildStyle(),
              icon: icon!,
              label: ButtonText(
                text: text,
                textClr: textClr ?? btnClr,
                btnClr: btnClr,
                fontFamily: fontFamily,
                isLoaderBtn: isLoaderBtn,
                isFilledBtn: isFilledBtn,
                isLightBaground: isLightBaground,
              ),
            ),
    );
  }

  ButtonStyle _buildStyle() {
    return TextButton.styleFrom(
        elevation: elevation ?? (isFilledBtn ? 4 : 0),
        shadowColor: isFilledBtn ? btnClr : null,
        iconColor: Colors.white,
        padding: minHeight == null
            ? EdgeInsets.symmetric(
                horizontal: 16, vertical: isExpand ? 14 : 12)
            : null,
        backgroundColor: isFilledBtn ? btnClr : null,
        shape: RoundedRectangleBorder(
            side: BorderSide(color: borderSideClr ?? btnClr),
            borderRadius: BorderRadius.all(
                Radius.circular(isRounded ? btnRadius : 0))));
  }
}

class ButtonText extends StatelessWidget {
  const ButtonText(
      {super.key,
      required this.text,
      required this.btnClr,
      required this.isFilledBtn,
      this.isLightBaground = false,
      this.isLoaderBtn = false,
      this.fontFamily = inter6SemiBold,
      this.textClr = primaryBlackClr});

  final String text, fontFamily;
  final Color btnClr;
  final bool isFilledBtn, isLoaderBtn;
  final bool isLightBaground;
  final Color textClr;

  @override
  Widget build(BuildContext context) {
    return isLoaderBtn
        ? const CupertinoActivityIndicator(
            color: Colors.black,
            animating: true,
          )
        : AppText(text,
            family: fontFamily,
            color: isFilledBtn && isLightBaground
                ? textClr
                : isFilledBtn
                    ? Colors.white
                    : btnClr);
  }
}
