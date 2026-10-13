import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

Widget testApp({
  required Widget home,
  Brightness brightness = Brightness.light,
}) {
  final ui = brightness == Brightness.light
      ? UiColors.light()
      : UiColors.dark();
  return MaterialApp(
    theme: buildAppTheme(ui, brightness),
    home: Scaffold(body: home),
  );
}
