import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every size and variant in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiStreakBadgeSize.values)
                for (final variant in UiStreakBadgeVariant.values)
                  UiStreakBadge(
                    streak: 7,
                    size: size,
                    variant: variant,
                    suffix: 'd',
                  ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('7d'), findsNWidgets(8));
      expect(find.byType(FaIcon), findsNWidgets(8));
    });
  }

  testWidgets('hides when streak is null, zero, or negative', (tester) async {
    for (final streak in [null, 0, -2]) {
      await tester.pumpWidget(
        themedWidgetTestHost(UiStreakBadge(streak: streak)),
      );
      expect(find.byType(FaIcon), findsNothing);
    }
  });

  testWidgets('shows zero when showZero is set', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const UiStreakBadge(streak: 0, showZero: true)),
    );
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('tooltip names the period', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStreakBadge(streak: 3, period: UiStreakPeriod.weekly),
      ),
    );
    final tooltip = tester.widget<Tooltip>(find.byType(Tooltip));
    expect(tooltip.message, '3 Week Streak');
  });

  testWidgets('sizes map to website text and icon sizes', (tester) async {
    const expected = {
      UiStreakBadgeSize.xs: (10.0, 10.0),
      UiStreakBadgeSize.sm: (11.0, 11.0),
      UiStreakBadgeSize.md: (12.0, 12.0),
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(
        themedWidgetTestHost(UiStreakBadge(streak: 4, size: entry.key)),
      );
      final text = tester.widget<Text>(find.text('4'));
      expect(text.style!.fontSize, entry.value.$1);
      final icon = tester.widget<FaIcon>(find.byType(FaIcon));
      expect(icon.size, entry.value.$2);
    }
  });

  testWidgets('pill variant is bordered with the warning tint', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStreakBadge(streak: 5, variant: UiStreakBadgeVariant.pill),
      ),
    );
    final padded = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(UiStreakBadge),
            matching: find.byType(Container),
          ),
        )
        .first;
    final decoration = padded.decoration! as BoxDecoration;
    expect(decoration.borderRadius, UiRadius.brMd);
    expect(decoration.border, isNotNull);
    expect(
      padded.padding,
      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    );
  });
}
