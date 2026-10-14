import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

void main() {
  test('buildAppTheme sets the font family and registers the palette', () {
    final ui = UiColors.dark();
    final theme = buildAppTheme(ui, Brightness.dark);

    expect(theme.textTheme.bodyLarge?.fontFamily, 'PlusJakartaSans');
    expect(theme.textTheme.bodyMedium?.fontFamily, 'PlusJakartaSans');
    expect(theme.extension<UiColors>(), same(ui));
  });

  test('text sizes follow the website scale', () {
    final theme = buildAppTheme(UiColors.light(), Brightness.light);

    expect(theme.textTheme.bodyMedium?.fontSize, 14);
    expect(theme.textTheme.bodySmall?.fontSize, 12);
    expect(theme.textTheme.titleSmall?.fontSize, 16);
    expect(theme.textTheme.titleMedium?.fontSize, 18);
    expect(theme.textTheme.titleLarge?.fontSize, 20);
    expect(theme.textTheme.headlineSmall?.fontSize, 24);
  });

  test('component themes use the palette tokens', () {
    final ui = UiColors.light(accent: const Color(0xFF2563EB));
    final theme = buildAppTheme(ui, Brightness.light);

    expect(theme.appBarTheme.elevation, 0);
    expect(theme.appBarTheme.backgroundColor, ui.surface);
    expect(theme.inputDecorationTheme.filled, isFalse);
    expect(theme.inputDecorationTheme.border, InputBorder.none);
    expect(theme.bottomSheetTheme.backgroundColor, ui.surfaceRaised);
    expect(theme.dialogTheme.backgroundColor, ui.surfaceRaised);
    expect(theme.snackBarTheme.backgroundColor, ui.surfaceOverlay);
    expect(theme.progressIndicatorTheme.color, ui.accent);
    expect(
      theme.filledButtonTheme.style?.backgroundColor?.resolve({}),
      ui.accent,
    );
  });
}
