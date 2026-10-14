import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';

import 'widget_test_host.dart';

AnimatedContainer _surface(WidgetTester tester) {
  return tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every variant and size in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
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

  testWidgets('padding matches the website card sizes', (tester) async {
    const expected = {
      UiCardSize.sm: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      UiCardSize.md: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      UiCardSize.lg: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(
        themedWidgetTestHost(
          UiCard(size: entry.key, child: const Text('Body')),
        ),
      );
      expect(_surface(tester).padding, entry.value);
    }
  });

  testWidgets('radius is xl and the shadow is the 2xs token', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const UiCard(child: Text('Body'))),
    );
    final decoration = _surface(tester).decoration! as BoxDecoration;
    expect(decoration.borderRadius, UiRadius.brXl);
    expect(decoration.boxShadow, UiShadow.xs2);
  });

  testWidgets('highlighted and completed use accent and surface tokens', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiCard(variant: UiCardVariant.highlighted, child: Text('Hi')),
      ),
    );
    final ui = tester.element(find.byType(UiCard)).ui;
    var decoration = _surface(tester).decoration! as BoxDecoration;
    expect(decoration.color, ui.accent.withValues(alpha: 0.03));
    expect(
      (decoration.border! as Border).top.color,
      ui.accent.withValues(alpha: 0.35),
    );

    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiCard(variant: UiCardVariant.completed, child: Text('Done')),
      ),
    );
    decoration = _surface(tester).decoration! as BoxDecoration;
    expect(decoration.color, ui.surface.withValues(alpha: 0.4));
  });

  testWidgets('onTap fires when tapped', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      themedWidgetTestHost(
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
      themedWidgetTestHost(const UiCard(child: Text('Static'))),
    );
    await tester.tap(find.text('Static'));
    expect(tester.takeException(), isNull);
  });
}
