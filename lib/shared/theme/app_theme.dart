import 'package:flutter/material.dart';

import 'ui_colors.dart';

ThemeData buildAppTheme(UiColors ui, Brightness brightness) {
  return ThemeData(
    brightness: brightness,
    useMaterial3: true,
    scaffoldBackgroundColor: ui.base,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ui.accent,
      brightness: brightness,
      primary: ui.accent,
      onPrimary: ui.accentContrast,
      surface: ui.surface,
      onSurface: ui.text,
      error: ui.danger,
      onError: ui.dangerContrast,
    ),
    dividerColor: ui.border,
    extensions: [ui],
  );
}
