import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

import 'test_app.dart';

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
}
