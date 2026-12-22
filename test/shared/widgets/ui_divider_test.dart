import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders plain and inset in $brightness', (tester) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [UiDivider(), UiDivider(inset: true)],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(UiDivider), findsNWidgets(2));
    });
  }

  testWidgets('divider is 1px tall in the border token', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const SizedBox(width: 120, child: UiDivider())),
    );
    expect(tester.getSize(find.byType(UiDivider)).height, UiBorder.width);
    final ui = tester.element(find.byType(UiDivider)).ui;
    final container = tester.widget<Container>(
      find.descendant(
        of: find.byType(UiDivider),
        matching: find.byType(Container),
      ),
    );
    expect(container.color, ui.border);
  });

  testWidgets('inset adds 16px side margins', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const SizedBox(width: 120, child: UiDivider(inset: true)),
      ),
    );
    final container = tester.widget<Container>(
      find.descendant(
        of: find.byType(UiDivider),
        matching: find.byType(Container),
      ),
    );
    expect(container.margin, const EdgeInsets.symmetric(horizontal: 16));
  });
}
