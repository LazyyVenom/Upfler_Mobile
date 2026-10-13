import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

ProviderContainer _container(SharedPreferences prefs) {
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test(
    'defaults to dark mode and indigo accent without stored values',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final container = _container(prefs);

      expect(
        container.read(themeControllerProvider),
        const ThemeSettings(mode: ThemeMode.dark, accent: AccentId.indigo),
      );
    },
  );

  test('changes persist and reload from shared preferences', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final first = _container(prefs);
    first.read(themeControllerProvider.notifier)
      ..setMode(ThemeMode.light)
      ..setAccent(AccentId.rose);

    expect(prefs.getString('theme'), 'light');
    expect(prefs.getString('accent'), 'rose');

    final reloaded = _container(prefs);
    expect(
      reloaded.read(themeControllerProvider),
      const ThemeSettings(mode: ThemeMode.light, accent: AccentId.rose),
    );
  });

  test('stored values load on startup', () async {
    SharedPreferences.setMockInitialValues({
      'theme': 'system',
      'accent': 'cyan',
    });
    final prefs = await SharedPreferences.getInstance();
    final container = _container(prefs);

    expect(
      container.read(themeControllerProvider),
      const ThemeSettings(mode: ThemeMode.system, accent: AccentId.cyan),
    );
  });

  test('unknown stored values fall back to defaults', () async {
    SharedPreferences.setMockInitialValues({
      'theme': 'sepia',
      'accent': 'purple',
    });
    final prefs = await SharedPreferences.getInstance();
    final container = _container(prefs);

    expect(
      container.read(themeControllerProvider),
      const ThemeSettings(mode: ThemeMode.dark, accent: AccentId.indigo),
    );
  });

  test('toggle flips between light and dark and persists', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = _container(prefs);
    final notifier = container.read(themeControllerProvider.notifier);

    notifier.toggle();
    expect(container.read(themeControllerProvider).mode, ThemeMode.light);
    expect(prefs.getString('theme'), 'light');

    notifier.toggle();
    expect(container.read(themeControllerProvider).mode, ThemeMode.dark);
    expect(prefs.getString('theme'), 'dark');
  });

  test('uiColorsFor uses the accent for the brightness', () {
    final light = uiColorsFor(Brightness.light, AccentId.rose);
    expect(light.accent, const Color(0xFFE11D48));
    expect(light.accentContrast, const Color(0xFFFFFFFF));
    expect(light.base, UiColors.light().base);

    final dark = uiColorsFor(Brightness.dark, AccentId.cyan);
    expect(dark.accent, const Color(0xFF06B6D4));
    expect(dark.accentContrast, const Color(0xFF08343D));
    expect(dark.base, UiColors.dark().base);
  });

  test('themeFor builds a theme carrying the accented palette', () {
    final theme = themeFor(Brightness.dark, AccentId.amber);

    expect(theme.brightness, Brightness.dark);
    expect(theme.textTheme.bodyLarge?.fontFamily, 'PlusJakartaSans');
    expect(theme.extension<UiColors>()!.accent, const Color(0xFFF59E0B));
  });
}
