import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';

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

  testWidgets('pill and icon render', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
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
}
