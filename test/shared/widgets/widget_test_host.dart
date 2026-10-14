import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

Widget widgetTestHost(
  Widget child, {
  Brightness brightness = Brightness.light,
}) {
  final ui = brightness == Brightness.dark ? UiColors.dark() : UiColors.light();
  return MaterialApp(
    theme: buildAppTheme(ui, brightness),
    home: Scaffold(body: Center(child: child)),
  );
}

Widget themedHost(Widget child, Brightness brightness) =>
    themedWidgetTestHost(child, brightness: brightness);

Widget themedWidgetTestHost(
  Widget child, {
  Brightness brightness = Brightness.light,
}) {
  return MaterialApp(
    theme: themeFor(brightness, AccentId.indigo),
    home: Scaffold(body: Center(child: child)),
  );
}
