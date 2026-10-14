import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress_ring.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders rings with a centered child in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              UiProgressRing(value: 0),
              UiProgressRing(value: 50, size: 48, stroke: 4),
              UiProgressRing(value: 100, size: 64, child: UiText('100%')),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(UiProgressRing), findsNWidgets(3));
      expect(find.text('100%'), findsOneWidget);
    });
  }

  testWidgets('size sets the square footprint', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const UiProgressRing(value: 10, size: 48)),
    );
    expect(tester.getSize(find.byType(UiProgressRing)), const Size(48, 48));
  });

  testWidgets('default size is 36', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const UiProgressRing(value: 5)),
    );
    expect(tester.getSize(find.byType(UiProgressRing)), const Size(36, 36));
  });

  testWidgets('values above max and zero max do not throw', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const Column(
          children: [
            UiProgressRing(value: 500),
            UiProgressRing(value: 10, max: 0),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
