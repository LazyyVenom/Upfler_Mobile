import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

import 'test_app.dart';

import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('skeleton builds in ${brightness.name} theme', (tester) async {
      await tester.pumpWidget(
        testApp(
          brightness: brightness,
          home: const Column(
            children: [
              UiSkeleton(width: 120, height: 16),
              UiSkeleton(height: 40, radius: 12),
            ],
          ),
        ),
      );
      expect(find.byType(UiSkeleton), findsNWidgets(2));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
    });

    testWidgets('page skeleton builds in ${brightness.name} theme', (
      tester,
    ) async {
      await tester.pumpWidget(
        testApp(brightness: brightness, home: const UiPageSkeleton()),
      );
      expect(find.text('Loading…'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('page skeleton label is sm faded text', (tester) async {
    await tester.pumpWidget(testApp(home: const UiPageSkeleton()));
    final label = tester.widget<Text>(find.text('Loading…'));
    expect(label.style?.fontSize, 14);
    expect(
      label.style?.color,
      uiColorsFor(Brightness.light, AccentId.indigo).textFaded,
    );
  });
}
