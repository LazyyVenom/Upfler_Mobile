import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

void main() {
  test('light and dark palettes match the website tokens', () {
    expect(UiColors.light().base, const Color(0xFFFAFAFA));
    expect(UiColors.dark().base, const Color(0xFF000000));
    expect(UiColors.dark().textMuted, const Color(0xFFA1A1AA));
  });

  test('accent derived colors follow the accent', () {
    final ui = UiColors.light(accent: const Color(0xFF059669));
    expect(ui.accent, const Color(0xFF059669));
    expect(ui.accentMuted.a, closeTo(0.12, 0.01));
  });

  test('lerp endpoints return the source palettes', () {
    final a = UiColors.light();
    final b = UiColors.dark();
    expect(a.lerp(b, 0).base, a.base);
    expect(a.lerp(b, 1).base, b.base);
  });

  testWidgets('context.ui resolves from the theme', (tester) async {
    late UiColors resolved;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(UiColors.dark(), Brightness.dark),
        home: Builder(
          builder: (context) {
            resolved = context.ui;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(resolved.surface, const Color(0xFF0C0C0E));
  });
}
