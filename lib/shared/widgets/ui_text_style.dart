import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_typography.dart';

TextStyle uiTextStyle(
  BuildContext context, {
  required double fontSize,
  required double lineHeight,
  required Color color,
  FontWeight fontWeight = FontWeight.w400,
  double? letterSpacing,
}) {
  return TextStyle(
    fontFamily:
        Theme.of(context).textTheme.bodyMedium?.fontFamily ?? uiFontFamily,
    fontSize: fontSize,
    height: lineHeight / fontSize,
    color: color,
    fontWeight: fontWeight,
    letterSpacing: letterSpacing,
  );
}
