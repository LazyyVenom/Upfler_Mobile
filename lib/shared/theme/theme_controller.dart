import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'accents.dart';
import 'app_theme.dart';
import 'ui_colors.dart';

const _themeKey = 'theme';
const _accentKey = 'accent';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) =>
      throw UnimplementedError('sharedPreferencesProvider must be overridden'),
);

@immutable
class ThemeSettings {
  const ThemeSettings({
    this.mode = ThemeMode.dark,
    this.accent = defaultAccent,
  });

  final ThemeMode mode;
  final AccentId accent;

  ThemeSettings copyWith({ThemeMode? mode, AccentId? accent}) {
    return ThemeSettings(
      mode: mode ?? this.mode,
      accent: accent ?? this.accent,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ThemeSettings &&
        other.mode == mode &&
        other.accent == accent;
  }

  @override
  int get hashCode => Object.hash(mode, accent);
}

ThemeMode? _themeModeFromName(String? name) {
  for (final mode in ThemeMode.values) {
    if (mode.name == name) {
      return mode;
    }
  }
  return null;
}

class ThemeController extends Notifier<ThemeSettings> {
  @override
  ThemeSettings build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return ThemeSettings(
      mode: _themeModeFromName(prefs.getString(_themeKey)) ?? ThemeMode.dark,
      accent: accentFromName(prefs.getString(_accentKey)) ?? defaultAccent,
    );
  }

  void setMode(ThemeMode mode) {
    state = state.copyWith(mode: mode);
    ref.read(sharedPreferencesProvider).setString(_themeKey, mode.name);
  }

  void setAccent(AccentId accent) {
    state = state.copyWith(accent: accent);
    ref.read(sharedPreferencesProvider).setString(_accentKey, accent.name);
  }

  void toggle() {
    setMode(state.mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}

final themeControllerProvider =
    NotifierProvider<ThemeController, ThemeSettings>(ThemeController.new);

UiColors uiColorsFor(Brightness brightness, AccentId accent) {
  final shade = accent.shade(brightness);
  return brightness == Brightness.dark
      ? UiColors.dark(accent: shade.value, accentContrast: shade.contrast)
      : UiColors.light(accent: shade.value, accentContrast: shade.contrast);
}

ThemeData themeFor(Brightness brightness, AccentId accent) {
  return buildAppTheme(uiColorsFor(brightness, accent), brightness);
}
