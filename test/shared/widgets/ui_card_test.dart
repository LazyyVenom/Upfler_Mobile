import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every variant and size in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        widgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final variant in UiCardVariant.values)
                for (final size in UiCardSize.values)
                  UiCard(
                    variant: variant,
                    size: size,
                    child: Text('${variant.name}-${size.name}'),
                  ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      for (final variant in UiCardVariant.values) {
        for (final size in UiCardSize.values) {
          expect(find.text('${variant.name}-${size.name}'), findsOneWidget);
        }
      }
    });
  }

  testWidgets('onTap fires when tapped', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(
        UiCard(
          variant: UiCardVariant.completed,
          onTap: () => taps++,
          child: const Text('Item'),
        ),
      ),
    );
    await tester.tap(find.text('Item'));
    expect(taps, 1);
  });

  testWidgets('without onTap nothing happens on tap', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(const UiCard(child: Text('Static'))),
    );
    await tester.tap(find.text('Static'));
    expect(tester.takeException(), isNull);
  });
}
