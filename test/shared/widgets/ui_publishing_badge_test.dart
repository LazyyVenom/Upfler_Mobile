import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every type in both modes in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final type in [null, ...PublishingType.values])
                UiPublishingBadge(type: type),
              for (final type in [null, ...PublishingType.values])
                UiPublishingBadge(type: type, muted: true),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('public and missing types render nothing by default', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const Column(
          children: [
            UiPublishingBadge(type: PublishingType.public),
            UiPublishingBadge(type: null),
          ],
        ),
      ),
    );
    expect(find.byType(FaIcon), findsNothing);
  });

  testWidgets('friends and private show 11px icons with their tooltips', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const Column(
          children: [
            UiPublishingBadge(type: PublishingType.friends),
            UiPublishingBadge(type: PublishingType.private),
          ],
        ),
      ),
    );
    final icons = tester.widgetList<FaIcon>(find.byType(FaIcon)).toList();
    expect(icons.map((icon) => icon.size), [11, 11]);
    final tooltips = tester
        .widgetList<Tooltip>(find.byType(Tooltip))
        .map((tooltip) => tooltip.message);
    expect(tooltips, [
      'Only shared with friends',
      'Private (only visible to you)',
    ]);
  });

  testWidgets('muted mode shows every type as a plain icon', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const Column(
          children: [
            UiPublishingBadge(type: PublishingType.public, muted: true),
            UiPublishingBadge(type: PublishingType.friends, muted: true),
            UiPublishingBadge(type: PublishingType.private, muted: true),
          ],
        ),
      ),
    );
    final icons = tester.widgetList<FaIcon>(find.byType(FaIcon)).toList();
    expect(icons.map((icon) => icon.icon), [
      FontAwesomeIcons.earthAmericas.data,
      FontAwesomeIcons.userGroup.data,
      FontAwesomeIcons.lock.data,
    ]);
    expect(icons.map((icon) => icon.size), [11, 11, 10]);
  });
}
