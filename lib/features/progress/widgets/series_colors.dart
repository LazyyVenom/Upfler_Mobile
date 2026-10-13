import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

Color habitSeriesColor(UiColors ui, int index) {
  return switch (index % 8) {
    0 => ui.seriesIndigo,
    1 => ui.seriesEmerald,
    2 => ui.seriesAmber,
    3 => ui.seriesCyan,
    4 => ui.seriesRose,
    5 => ui.seriesViolet,
    6 => ui.seriesTeal,
    _ => ui.seriesCoral,
  };
}

Color trackerSeriesColor(UiColors ui, ColorThemeKey key) {
  return switch (key) {
    ColorThemeKey.emerald => ui.seriesEmerald,
    ColorThemeKey.amber => ui.seriesAmber,
    ColorThemeKey.rose => ui.seriesRose,
    ColorThemeKey.indigo => ui.seriesIndigo,
    ColorThemeKey.cyan => ui.seriesCyan,
  };
}

Color trackerSeriesTextColor(UiColors ui, ColorThemeKey key) {
  return switch (key) {
    ColorThemeKey.emerald => ui.seriesEmeraldText,
    ColorThemeKey.amber => ui.seriesAmberText,
    ColorThemeKey.rose => ui.seriesRoseText,
    ColorThemeKey.indigo => ui.seriesIndigoText,
    ColorThemeKey.cyan => ui.seriesCyanText,
  };
}
