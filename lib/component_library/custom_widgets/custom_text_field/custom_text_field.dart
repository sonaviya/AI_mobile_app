import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  CustomText({
    super.key,
    this.title = "",
    this.textColor,
    this.textAlign,
    this.decrease = 0,
    this.height,
    this.fontWeight,
    this.maxLines,
    this.fontSize,
    this.overflow,
    this.letterSpacing,
    this.wordSpacing,
    this.fontStyle,
    this.textDecoration,
    this.textBaseline,
    this.shadows,
    this.locale,
    this.textDirection,
    this.strutStyle,
  });

  final Color? textColor;
  String? title;
  final TextAlign? textAlign;
  final int? maxLines;
  final double? fontSize;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;
  final double? height;
  final double? decrease;

  // Additional customizations
  final double? letterSpacing;
  final double? wordSpacing;
  final FontStyle? fontStyle;
  final TextDecoration? textDecoration;
  final TextBaseline? textBaseline;
  final List<Shadow>? shadows;
  final Locale? locale;
  final TextDirection? textDirection;
  final StrutStyle? strutStyle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Text(
        title ?? "",
        style: TextStyle(
          fontSize: fontSize != null ? fontSize! - decrease! : 18 - decrease!,
          height: height,
          fontWeight: fontWeight ?? FontWeight.w800,
          color: textColor ?? Colors.black,
          letterSpacing: letterSpacing,
          wordSpacing: wordSpacing,
          fontStyle: fontStyle,
          decoration: textDecoration,
          textBaseline: textBaseline,
          shadows: shadows,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        locale: locale,
        textDirection: textDirection,
        strutStyle: strutStyle,
      ),
    );
  }
}
