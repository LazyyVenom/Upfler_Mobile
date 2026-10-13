import 'package:flutter/material.dart';

@immutable
class UiColors extends ThemeExtension<UiColors> {
  const UiColors({
    required this.base,
    required this.surface,
    required this.surfaceRaised,
    required this.surfaceOverlay,
    required this.surfaceInset,
    required this.bold,
    required this.hover,
    required this.active,
    required this.text,
    required this.textHeading,
    required this.textSecondary,
    required this.textMuted,
    required this.textFaded,
    required this.textInverse,
    required this.textLink,
    required this.border,
    required this.borderSubtle,
    required this.borderBold,
    required this.accent,
    required this.accentContrast,
    required this.accentHover,
    required this.accentMuted,
    required this.success,
    required this.warning,
    required this.danger,
    required this.dangerContrast,
    required this.info,
    required this.scrim,
    required this.seriesIndigo,
    required this.seriesIndigoText,
    required this.seriesEmerald,
    required this.seriesEmeraldText,
    required this.seriesAmber,
    required this.seriesAmberText,
    required this.seriesCyan,
    required this.seriesCyanText,
    required this.seriesRose,
    required this.seriesRoseText,
    required this.seriesViolet,
    required this.seriesVioletText,
    required this.seriesTeal,
    required this.seriesTealText,
    required this.seriesCoral,
    required this.seriesCoralText,
  });

  factory UiColors.light({
    Color accent = const Color(0xFF4F46E5),
    Color accentContrast = const Color(0xFFFFFFFF),
  }) {
    return UiColors(
      base: const Color(0xFFFAFAFA),
      surface: const Color(0xFFFFFFFF),
      surfaceRaised: const Color(0xFFFFFFFF),
      surfaceOverlay: const Color(0xFFE4E4E7),
      surfaceInset: const Color(0xFFF4F4F5),
      bold: const Color(0xFF18181B),
      hover: const Color(0xFFF4F4F5),
      active: const Color(0xFFE4E4E7),
      text: const Color(0xFF18181B),
      textHeading: const Color(0xFF18181B),
      textSecondary: const Color(0xFF52525B),
      textMuted: const Color(0xFF71717A),
      textFaded: const Color(0xFFA1A1AA),
      textInverse: const Color(0xFFFFFFFF),
      textLink: const Color(0xFF2563EB),
      border: const Color(0xFFE4E4E7),
      borderSubtle: const Color(0xFFF4F4F5),
      borderBold: const Color(0xFFA1A1AA),
      accent: accent,
      accentContrast: accentContrast,
      accentHover: Color.lerp(accent, const Color(0xFF000000), 0.15)!,
      accentMuted: accent.withValues(alpha: 0.12),
      success: const Color(0xFF22C55E),
      warning: const Color(0xFFEAB308),
      danger: const Color(0xFFEF4444),
      dangerContrast: const Color(0xFFFFFFFF),
      info: const Color(0xFF3B82F6),
      scrim: const Color(0x99000000),
      seriesIndigo: const Color(0xFF5F6CD6),
      seriesIndigoText: const Color(0xFF505DC2),
      seriesEmerald: const Color(0xFF2DB077),
      seriesEmeraldText: const Color(0xFF238C5E),
      seriesAmber: const Color(0xFFD68D29),
      seriesAmberText: const Color(0xFFAD6E1A),
      seriesCyan: const Color(0xFF27A0BB),
      seriesCyanText: const Color(0xFF1B7E94),
      seriesRose: const Color(0xFFCF4C6D),
      seriesRoseText: const Color(0xFFA83350),
      seriesViolet: const Color(0xFF8A5EC9),
      seriesVioletText: const Color(0xFF6C43A8),
      seriesTeal: const Color(0xFF22998A),
      seriesTealText: const Color(0xFF18786C),
      seriesCoral: const Color(0xFFCF6834),
      seriesCoralText: const Color(0xFFA64E22),
    );
  }

  factory UiColors.dark({
    Color accent = const Color(0xFF6366F1),
    Color accentContrast = const Color(0xFFFFFFFF),
  }) {
    return UiColors(
      base: const Color(0xFF000000),
      surface: const Color(0xFF0C0C0E),
      surfaceRaised: const Color(0xFF141417),
      surfaceOverlay: const Color(0xFF232328),
      surfaceInset: const Color(0xFF08080A),
      bold: const Color(0xFFF4F4F5),
      hover: const Color(0xFF1C1C20),
      active: const Color(0xFF27272C),
      text: const Color(0xFFF4F4F5),
      textHeading: const Color(0xFFF4F4F5),
      textSecondary: const Color(0xFFD4D4D8),
      textMuted: const Color(0xFFA1A1AA),
      textFaded: const Color(0xFF52525B),
      textInverse: const Color(0xFF09090B),
      textLink: const Color(0xFF60A5FA),
      border: const Color(0xFF232328),
      borderSubtle: const Color(0xFF18181C),
      borderBold: const Color(0xFF383842),
      accent: accent,
      accentContrast: accentContrast,
      accentHover: Color.lerp(accent, const Color(0xFFFFFFFF), 0.15)!,
      accentMuted: accent.withValues(alpha: 0.18),
      success: const Color(0xFF4ADE80),
      warning: const Color(0xFFFACC15),
      danger: const Color(0xFFF87171),
      dangerContrast: const Color(0xFFFFFFFF),
      info: const Color(0xFF60A5FA),
      scrim: const Color(0x99000000),
      seriesIndigo: const Color(0xFF5F6CD6),
      seriesIndigoText: const Color(0xFF808CE6),
      seriesEmerald: const Color(0xFF2DB077),
      seriesEmeraldText: const Color(0xFF3FC78C),
      seriesAmber: const Color(0xFFD68D29),
      seriesAmberText: const Color(0xFFE8A548),
      seriesCyan: const Color(0xFF27A0BB),
      seriesCyanText: const Color(0xFF45B7CF),
      seriesRose: const Color(0xFFCF4C6D),
      seriesRoseText: const Color(0xFFE06B87),
      seriesViolet: const Color(0xFF8A5EC9),
      seriesVioletText: const Color(0xFFA882E3),
      seriesTeal: const Color(0xFF22998A),
      seriesTealText: const Color(0xFF41B7A7),
      seriesCoral: const Color(0xFFCF6834),
      seriesCoralText: const Color(0xFFE38554),
    );
  }

  final Color base;
  final Color surface;
  final Color surfaceRaised;
  final Color surfaceOverlay;
  final Color surfaceInset;
  final Color bold;
  final Color hover;
  final Color active;
  final Color text;
  final Color textHeading;
  final Color textSecondary;
  final Color textMuted;
  final Color textFaded;
  final Color textInverse;
  final Color textLink;
  final Color border;
  final Color borderSubtle;
  final Color borderBold;
  final Color accent;
  final Color accentContrast;
  final Color accentHover;
  final Color accentMuted;
  final Color success;
  final Color warning;
  final Color danger;
  final Color dangerContrast;
  final Color info;
  final Color scrim;
  final Color seriesIndigo;
  final Color seriesIndigoText;
  final Color seriesEmerald;
  final Color seriesEmeraldText;
  final Color seriesAmber;
  final Color seriesAmberText;
  final Color seriesCyan;
  final Color seriesCyanText;
  final Color seriesRose;
  final Color seriesRoseText;
  final Color seriesViolet;
  final Color seriesVioletText;
  final Color seriesTeal;
  final Color seriesTealText;
  final Color seriesCoral;
  final Color seriesCoralText;

  List<Color> get _all => [
    base,
    surface,
    surfaceRaised,
    surfaceOverlay,
    surfaceInset,
    bold,
    hover,
    active,
    text,
    textHeading,
    textSecondary,
    textMuted,
    textFaded,
    textInverse,
    textLink,
    border,
    borderSubtle,
    borderBold,
    accent,
    accentContrast,
    accentHover,
    accentMuted,
    success,
    warning,
    danger,
    dangerContrast,
    info,
    scrim,
    seriesIndigo,
    seriesIndigoText,
    seriesEmerald,
    seriesEmeraldText,
    seriesAmber,
    seriesAmberText,
    seriesCyan,
    seriesCyanText,
    seriesRose,
    seriesRoseText,
    seriesViolet,
    seriesVioletText,
    seriesTeal,
    seriesTealText,
    seriesCoral,
    seriesCoralText,
  ];

  static UiColors _fromList(List<Color> c) {
    var i = 0;
    Color next() => c[i++];
    return UiColors(
      base: next(),
      surface: next(),
      surfaceRaised: next(),
      surfaceOverlay: next(),
      surfaceInset: next(),
      bold: next(),
      hover: next(),
      active: next(),
      text: next(),
      textHeading: next(),
      textSecondary: next(),
      textMuted: next(),
      textFaded: next(),
      textInverse: next(),
      textLink: next(),
      border: next(),
      borderSubtle: next(),
      borderBold: next(),
      accent: next(),
      accentContrast: next(),
      accentHover: next(),
      accentMuted: next(),
      success: next(),
      warning: next(),
      danger: next(),
      dangerContrast: next(),
      info: next(),
      scrim: next(),
      seriesIndigo: next(),
      seriesIndigoText: next(),
      seriesEmerald: next(),
      seriesEmeraldText: next(),
      seriesAmber: next(),
      seriesAmberText: next(),
      seriesCyan: next(),
      seriesCyanText: next(),
      seriesRose: next(),
      seriesRoseText: next(),
      seriesViolet: next(),
      seriesVioletText: next(),
      seriesTeal: next(),
      seriesTealText: next(),
      seriesCoral: next(),
      seriesCoralText: next(),
    );
  }

  @override
  UiColors copyWith() => this;

  @override
  UiColors lerp(UiColors? other, double t) {
    if (other == null) {
      return this;
    }
    final a = _all;
    final b = other._all;
    return _fromList([
      for (var i = 0; i < a.length; i++) Color.lerp(a[i], b[i], t)!,
    ]);
  }
}

extension UiColorsContext on BuildContext {
  UiColors get ui => Theme.of(this).extension<UiColors>()!;
}
