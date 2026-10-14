import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_panel_section.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders uppercase heading and children in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          const UiPanelSection(
            heading: 'Stats',
            children: [Text('Row one'), Text('Row two')],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('STATS'), findsOneWidget);
      expect(find.text('Row one'), findsOneWidget);
      expect(find.text('Row two'), findsOneWidget);
      expect(find.byType(UiCard), findsOneWidget);
    });
  }
}
