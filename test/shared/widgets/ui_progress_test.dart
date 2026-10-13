import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every size in $brightness', (tester) async {
      await tester.pumpWidget(
        widgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiProgressCapsuleSize.values)
                UiProgressCapsule(value: 40, size: size),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(UiProgressCapsule), findsNWidgets(3));
    });
  }

  testWidgets('bar width follows value over max and clamps', (tester) async {
    double barFactor() {
      return tester
          .widget<AnimatedFractionallySizedBox>(
            find.descendant(
              of: find.byType(UiProgressCapsule),
              matching: find.byType(AnimatedFractionallySizedBox),
            ),
          )
          .widthFactor!;
    }

    await tester.pumpWidget(
      widgetTestHost(const UiProgressCapsule(value: 50, max: 200)),
    );
    expect(barFactor(), 0.25);

    await tester.pumpWidget(
      widgetTestHost(const UiProgressCapsule(value: 500, max: 100)),
    );
    expect(barFactor(), 1);

    await tester.pumpWidget(
      widgetTestHost(const UiProgressCapsule(value: 10, max: 0)),
    );
    expect(barFactor(), 0);
  });

  testWidgets('heights match the website capsule sizes', (tester) async {
    const expected = {
      UiProgressCapsuleSize.xs: 4.0,
      UiProgressCapsuleSize.sm: 6.0,
      UiProgressCapsuleSize.md: 8.0,
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(
        widgetTestHost(UiProgressCapsule(value: 1, size: entry.key)),
      );
      expect(
        tester.getSize(find.byType(UiProgressCapsule)).height,
        entry.value,
      );
    }
  });
}
