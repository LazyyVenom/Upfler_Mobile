import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

void main() {
  test('text sizes follow the Tailwind scale used on the website', () {
    expect(UiTextSize.xs.fontSize, 12);
    expect(UiTextSize.xs.lineHeight, 16);
    expect(UiTextSize.sm.fontSize, 14);
    expect(UiTextSize.sm.lineHeight, 20);
    expect(UiTextSize.s11.fontSize, 11);
    expect(UiTextSize.xl2.fontSize, 24);
  });

  test('style uses the font, weight, line height and tracking', () {
    final style = uiTextStyleOf(
      size: UiTextSize.xs,
      color: const Color(0xFF111111),
      weight: UiWeight.semibold,
      tracking: UiTracking.wider,
    );
    expect(style.fontFamily, uiFontFamily);
    expect(style.fontWeight, FontWeight.w600);
    expect(style.height, closeTo(16 / 12, 0.0001));
    expect(style.letterSpacing, closeTo(0.6, 0.0001));
  });

  test('leading overrides the default line height', () {
    final style = uiTextStyleOf(
      size: UiTextSize.sm,
      color: const Color(0xFF111111),
      leading: UiLeading.none,
    );
    expect(style.height, 1);
  });

  test('radius and spacing tokens match Tailwind units', () {
    expect(UiSpace.s2_5, 10);
    expect(UiSpace.s4, 16);
    expect(UiRadius.xl, 12);
    expect(UiRadius.brXl2, BorderRadius.circular(16));
  });

  for (final brightness in Brightness.values) {
    testWidgets('UiText defaults to the theme text color ($brightness)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(brightness, AccentId.indigo),
          home: const UiText(
            'Hello',
            size: UiTextSize.s11,
            weight: UiWeight.bold,
            maxLines: 1,
          ),
        ),
      );
      final text = tester.widget<Text>(find.text('Hello'));
      final expected = uiColorsFor(brightness, AccentId.indigo).text;
      expect(text.style!.color, expected);
      expect(text.style!.fontSize, 11);
      expect(text.style!.fontWeight, FontWeight.w700);
      expect(text.overflow, TextOverflow.ellipsis);
    });
  }
}
