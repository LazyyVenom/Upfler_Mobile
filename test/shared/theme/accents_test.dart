import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';

void main() {
  test('accent values match the website accents table', () {
    expect(AccentId.zinc.light.value, const Color(0xFF18181B));
    expect(AccentId.zinc.dark.value, const Color(0xFFD4D4D8));
    expect(AccentId.zinc.dark.contrast, const Color(0xFF18181B));

    expect(AccentId.cyan.light.value, const Color(0xFF0891B2));
    expect(AccentId.cyan.dark.value, const Color(0xFF06B6D4));
    expect(AccentId.cyan.dark.contrast, const Color(0xFF08343D));

    expect(AccentId.amber.light.value, const Color(0xFFD97706));
    expect(AccentId.amber.light.contrast, const Color(0xFFFFFFFF));
    expect(AccentId.amber.dark.value, const Color(0xFFF59E0B));
    expect(AccentId.amber.dark.contrast, const Color(0xFF2B1A02));
  });

  test('labels follow the website accents table', () {
    expect(AccentId.indigo.label, 'Indigo');
    expect(AccentId.rose.label, 'Rose');
  });

  test('shade picks the variant for the brightness', () {
    expect(
      AccentId.blue.shade(Brightness.light).value,
      const Color(0xFF2563EB),
    );
    expect(AccentId.blue.shade(Brightness.dark).value, const Color(0xFF3B82F6));
  });

  test('default accent is indigo', () {
    expect(defaultAccent, AccentId.indigo);
  });

  test('accentFromName resolves known names and rejects others', () {
    expect(accentFromName('emerald'), AccentId.emerald);
    expect(accentFromName('Emerald'), isNull);
    expect(accentFromName('purple'), isNull);
    expect(accentFromName(null), isNull);
  });
}
