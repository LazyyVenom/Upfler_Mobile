import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_spinner.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every size in $brightness', (tester) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiSpinnerSize.values) UiSpinner(size: size),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
    });
  }

  testWidgets('sizes map to the website spinner dimensions', (tester) async {
    const expected = {
      UiSpinnerSize.xs: 12.0,
      UiSpinnerSize.sm: 14.0,
      UiSpinnerSize.md: 20.0,
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(themedWidgetTestHost(UiSpinner(size: entry.key)));
      expect(
        tester.getSize(find.byType(CircularProgressIndicator)),
        Size.square(entry.value),
      );
    }
  });
}
