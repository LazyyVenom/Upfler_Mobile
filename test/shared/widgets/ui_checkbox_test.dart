import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders both sizes checked and unchecked in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        widgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiCheckboxSize.values)
                for (final value in [true, false])
                  UiCheckbox(value: value, size: size, onChanged: (_) {}),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(FaIcon), findsNWidgets(2));
    });
  }

  testWidgets('tap reports the inverted value', (tester) async {
    bool? reported;
    await tester.pumpWidget(
      widgetTestHost(
        UiCheckbox(
          value: false,
          onChanged: (value) => reported = value,
          semanticLabel: 'Done',
        ),
      ),
    );
    await tester.tap(find.byType(UiCheckbox));
    expect(reported, isTrue);
  });

  testWidgets('null onChanged ignores taps', (tester) async {
    await tester.pumpWidget(widgetTestHost(const UiCheckbox(value: true)));
    await tester.tap(find.byType(UiCheckbox));
    expect(find.byType(FaIcon), findsOneWidget);
  });
}
