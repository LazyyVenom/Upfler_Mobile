import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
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
