import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';

import 'widget_test_host.dart';

BoxDecoration _decorationOf(WidgetTester tester, Finder badge) {
  final container = tester.widget<Container>(
    find.descendant(of: badge, matching: find.byType(Container)).first,
  );
  return container.decoration! as BoxDecoration;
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
              for (final variant in UiBadgeVariant.values)
                for (final size in UiBadgeSize.values)
                  UiBadge(
                    label: '${variant.name}-${size.name}',
                    variant: variant,
                    size: size,
                  ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      for (final variant in UiBadgeVariant.values) {
        for (final size in UiBadgeSize.values) {
          expect(find.text('${variant.name}-${size.name}'), findsOneWidget);
        }
      }
    });
  }

  testWidgets('heights and font sizes match the website badge sizes', (
    tester,
  ) async {
    const expected = {
      UiBadgeSize.xs: (20.0, 10.0),
      UiBadgeSize.sm: (24.0, 11.0),
      UiBadgeSize.md: (28.0, 12.0),
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(
        themedWidgetTestHost(UiBadge(label: 'Label', size: entry.key)),
      );
      final badge = find.byType(UiBadge);
      expect(tester.getSize(badge).height, entry.value.$1);
      final text = tester.widget<Text>(find.text('Label'));
      expect(text.style!.fontSize, entry.value.$2);
    }
  });

  testWidgets('pill uses a full radius and md uses the lg radius', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const UiBadge(label: 'Pill', pill: true)),
    );
    final pill = _decorationOf(tester, find.byType(UiBadge));
    expect(pill.borderRadius, UiRadius.brFull);

    await tester.pumpWidget(
      themedWidgetTestHost(const UiBadge(label: 'Block', size: UiBadgeSize.md)),
    );
    final block = _decorationOf(tester, find.byType(UiBadge));
    expect(block.borderRadius, BorderRadius.circular(UiRadius.lg));
  });

  testWidgets('accent variant fills with accent tokens', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiBadge(label: 'Accent', variant: UiBadgeVariant.accent),
      ),
    );
    final ui = tester.element(find.byType(UiBadge)).ui;
    final decoration = _decorationOf(tester, find.byType(UiBadge));
    expect(decoration.color, ui.accent);
    expect(decoration.border, isNull);
    final text = tester.widget<Text>(find.text('Accent'));
    expect(text.style!.color, ui.accentContrast);
    expect(text.style!.fontWeight, FontWeight.w600);
  });

  testWidgets('pill with icon renders the icon and label', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiBadge(
          label: 'Done',
          pill: true,
          size: UiBadgeSize.md,
          variant: UiBadgeVariant.success,
          icon: FaIcon(FontAwesomeIcons.check, size: 10),
        ),
      ),
    );
    expect(find.text('Done'), findsOneWidget);
    expect(find.byType(FaIcon), findsOneWidget);
  });

  testWidgets('tabular option turns on tabular figures', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(const UiBadge(label: '1111', tabular: true)),
    );
    final text = tester.widget<Text>(find.text('1111'));
    expect(
      text.style!.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });
}
