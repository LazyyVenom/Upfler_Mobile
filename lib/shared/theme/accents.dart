import 'package:flutter/material.dart';

@immutable
class AccentShade {
  const AccentShade(this.value, this.contrast);

  final Color value;
  final Color contrast;
}

enum AccentId {
  zinc(
    label: 'Zinc',
    light: AccentShade(Color(0xFF18181B), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFFD4D4D8), Color(0xFF18181B)),
  ),
  indigo(
    label: 'Indigo',
    light: AccentShade(Color(0xFF4F46E5), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFF6366F1), Color(0xFFFFFFFF)),
  ),
  violet(
    label: 'Violet',
    light: AccentShade(Color(0xFF7C3AED), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFF8B5CF6), Color(0xFFFFFFFF)),
  ),
  blue(
    label: 'Blue',
    light: AccentShade(Color(0xFF2563EB), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFF3B82F6), Color(0xFFFFFFFF)),
  ),
  cyan(
    label: 'Cyan',
    light: AccentShade(Color(0xFF0891B2), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFF06B6D4), Color(0xFF08343D)),
  ),
  emerald(
    label: 'Emerald',
    light: AccentShade(Color(0xFF059669), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFF10B981), Color(0xFF04291D)),
  ),
  amber(
    label: 'Amber',
    light: AccentShade(Color(0xFFD97706), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFFF59E0B), Color(0xFF2B1A02)),
  ),
  rose(
    label: 'Rose',
    light: AccentShade(Color(0xFFE11D48), Color(0xFFFFFFFF)),
    dark: AccentShade(Color(0xFFF43F5E), Color(0xFFFFFFFF)),
  );

  const AccentId({
    required this.label,
    required this.light,
    required this.dark,
  });

  final String label;
  final AccentShade light;
  final AccentShade dark;

  AccentShade shade(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

const defaultAccent = AccentId.indigo;

AccentId? accentFromName(String? name) {
  for (final accent in AccentId.values) {
    if (accent.name == name) {
      return accent;
    }
  }
  return null;
}
