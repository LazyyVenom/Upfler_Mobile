import 'package:flutter/material.dart';

import 'ui_colors.dart';

const _fontFamily = 'PlusJakartaSans';

ThemeData buildAppTheme(UiColors ui, Brightness brightness) {
  final shape8 = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: ui.border),
  );

  return ThemeData(
    brightness: brightness,
    useMaterial3: true,
    fontFamily: _fontFamily,
    splashFactory: NoSplash.splashFactory,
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
    textTheme: _textTheme(ui),
    appBarTheme: AppBarTheme(
      backgroundColor: ui.surface,
      foregroundColor: ui.text,
      surfaceTintColor: ui.surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ui.text,
      ),
    ),
    dividerColor: ui.border,
    dividerTheme: DividerThemeData(color: ui.border, thickness: 1, space: 1),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ui.surfaceInset,
      hintStyle: TextStyle(color: ui.textFaded),
      border: border,
      enabledBorder: border,
      disabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: ui.accent),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: ui.accent,
        foregroundColor: ui.accentContrast,
        shape: shape8,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ui.accent,
        side: BorderSide(color: ui.border),
        shape: shape8,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: ui.accent, shape: shape8),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: ui.surfaceRaised,
      modalBackgroundColor: ui.surfaceRaised,
      surfaceTintColor: ui.surfaceRaised,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: ui.surfaceRaised,
      surfaceTintColor: ui.surfaceRaised,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: ui.surfaceOverlay,
      contentTextStyle: TextStyle(fontFamily: _fontFamily, color: ui.text),
      shape: shape8,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: ui.accent,
      linearTrackColor: ui.surfaceOverlay,
      circularTrackColor: ui.surfaceOverlay,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ui.accentContrast
            : ui.textMuted,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ui.accent
            : ui.surfaceOverlay,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? ui.accent : ui.border,
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? ui.accent : null,
      ),
      checkColor: WidgetStatePropertyAll(ui.accentContrast),
    ),
    extensions: [ui],
  );
}

TextTheme _textTheme(UiColors ui) {
  final base = Typography.material2021().englishLike.apply(
    fontFamily: _fontFamily,
    bodyColor: ui.text,
    displayColor: ui.textHeading,
  );
  return base.copyWith(
    bodyLarge: base.bodyLarge!.copyWith(fontSize: 16),
    bodyMedium: base.bodyMedium!.copyWith(fontSize: 14),
    bodySmall: base.bodySmall!.copyWith(fontSize: 12, color: ui.textMuted),
    labelSmall: base.labelSmall!.copyWith(fontSize: 12, color: ui.textMuted),
    titleSmall: base.titleSmall!.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: ui.textHeading,
    ),
    titleMedium: base.titleMedium!.copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: ui.textHeading,
    ),
    titleLarge: base.titleLarge!.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: ui.textHeading,
    ),
    headlineSmall: base.headlineSmall!.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: ui.textHeading,
    ),
  );
}
