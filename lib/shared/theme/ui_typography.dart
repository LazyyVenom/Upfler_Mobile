import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

const String uiFontFamily = 'PlusJakartaSans';

enum UiTextSize {
  s7(7, 10.5),
  s8(8, 12),
  s9(9, 13.5),
  s10(10, 15),
  s11(11, 16.5),
  xs(12, 16),
  sm(14, 20),
  base(16, 24),
  lg(18, 28),
  xl(20, 28),
  xl2(24, 32),
  xl3(30, 36),
  xl4(36, 40),
  xl5(48, 48),
  xl6(60, 60),
  xl7(72, 72),
  xl8(96, 96);

  const UiTextSize(this.fontSize, this.lineHeight);

  final double fontSize;
  final double lineHeight;
}

enum UiWeight {
  normal(FontWeight.w400),
  medium(FontWeight.w500),
  semibold(FontWeight.w600),
  bold(FontWeight.w700),
  extrabold(FontWeight.w800),
  black(FontWeight.w900);

  const UiWeight(this.value);

  final FontWeight value;
}

enum UiLeading {
  none(1),
  tight(1.25),
  snug(1.375),
  normal(1.5),
  relaxed(1.625);

  const UiLeading(this.factor);

  final double factor;
}

enum UiTracking {
  tighter(-0.05),
  tight(-0.025),
  normal(0),
  wide(0.025),
  wider(0.05),
  widest(0.1);

  const UiTracking(this.em);

  final double em;
}

TextStyle uiTextStyleOf({
  required UiTextSize size,
  required Color color,
  UiWeight weight = UiWeight.normal,
  UiLeading? leading,
  UiTracking tracking = UiTracking.normal,
  bool italic = false,
  bool tabular = false,
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontFamily: uiFontFamily,
    fontSize: size.fontSize,
    height: leading?.factor ?? size.lineHeight / size.fontSize,
    fontWeight: weight.value,
    letterSpacing: tracking.em * size.fontSize,
    color: color,
    fontStyle: italic ? FontStyle.italic : FontStyle.normal,
    fontFeatures: tabular ? const [FontFeature.tabularFigures()] : null,
    decoration: decoration ?? TextDecoration.none,
    decorationColor: color,
  );
}

extension UiTextContext on BuildContext {
  TextStyle text(
    UiTextSize size, {
    UiWeight weight = UiWeight.normal,
    Color? color,
    UiLeading? leading,
    UiTracking tracking = UiTracking.normal,
    bool italic = false,
    bool tabular = false,
    TextDecoration? decoration,
  }) {
    return uiTextStyleOf(
      size: size,
      color: color ?? ui.text,
      weight: weight,
      leading: leading,
      tracking: tracking,
      italic: italic,
      tabular: tabular,
      decoration: decoration,
    );
  }
}
