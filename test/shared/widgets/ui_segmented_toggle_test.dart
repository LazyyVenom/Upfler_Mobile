import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_visibility_toggle.dart';

import 'widget_test_host.dart';

const _options = [
  UiSegmentedOption(value: 'day', label: 'Day'),
  UiSegmentedOption(
    value: 'week',
    label: 'Week',
    icon: FaIcon(FontAwesomeIcons.calendarWeek),
  ),
  UiSegmentedOption(value: 'month', label: 'Month'),
];

void main() {
  for (final brightness in Brightness.values) {
    for (final size in UiSegmentedSize.values) {
      testWidgets('renders ${size.name} in $brightness', (tester) async {
        await tester.pumpWidget(
          themedHost(
            UiSegmentedToggle<String>(
              options: _options,
              activeValue: 'week',
              onChanged: (_) {},
              size: size,
            ),
            brightness,
          ),
        );
        expect(tester.takeException(), isNull);
        for (final option in _options) {
          expect(find.text(option.label), findsOneWidget);
        }
      });
    }
  }

  testWidgets('tap reports the option value', (tester) async {
    final reported = <String>[];
    await tester.pumpWidget(
      widgetTestHost(
        UiSegmentedToggle<String>(
          options: _options,
          activeValue: 'day',
          onChanged: reported.add,
        ),
      ),
    );
    await tester.tap(find.text('Month'));
    expect(reported, ['month']);
  });

  testWidgets('the thumb sits under the active segment with the bold token', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiSegmentedToggle<String>(
          options: _options,
          activeValue: 'day',
          onChanged: (_) {},
        ),
      ),
    );
    final ui = UiColors.light();
    final thumb = find.byKey(const ValueKey('ui-segmented-thumb'));
    final decoration =
        tester.widget<DecoratedBox>(thumb).decoration as BoxDecoration;
    expect(decoration.color, ui.bold);
    final dayCell = find.ancestor(
      of: find.text('Day'),
      matching: find.byType(AnimatedContainer),
    );
    expect(tester.getRect(thumb).left, tester.getRect(dayCell).left);
    expect(tester.getRect(thumb).width, tester.getRect(dayCell).width);
    final day = tester.widget<Text>(find.text('Day'));
    final week = tester.widget<Text>(find.text('Week'));
    expect(day.style?.color, ui.textInverse);
    expect(week.style?.color, ui.textMuted);
  });

  testWidgets('null onChanged blocks taps', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        const UiSegmentedToggle<String>(options: _options, activeValue: 'day'),
      ),
    );
    await tester.tap(find.text('Week'));
    expect(tester.takeException(), isNull);
  });

  for (final brightness in Brightness.values) {
    testWidgets('visibility toggle renders in $brightness', (tester) async {
      await tester.pumpWidget(
        themedHost(
          UiVisibilityToggle(value: PublishingType.friends, onChanged: (_) {}),
          brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Public'), findsOneWidget);
      expect(find.text('Friends'), findsOneWidget);
      expect(find.text('Private'), findsOneWidget);
      expect(find.byType(FaIcon), findsNWidgets(3));
    });
  }

  testWidgets('visibility toggle reports the tapped publishing type', (
    tester,
  ) async {
    PublishingType? reported;
    await tester.pumpWidget(
      widgetTestHost(
        UiVisibilityToggle(
          value: PublishingType.public,
          onChanged: (value) => reported = value,
        ),
      ),
    );
    await tester.tap(find.text('Private'));
    expect(reported, PublishingType.private);
  });

  testWidgets('publishing toggle delegates to the visibility toggle', (
    tester,
  ) async {
    PublishingType? reported;
    await tester.pumpWidget(
      widgetTestHost(
        UiVisibilityToggle(
          value: PublishingType.public,
          onChanged: (value) => reported = value,
        ),
      ),
    );
    await tester.tap(find.text('Friends'));
    expect(reported, PublishingType.friends);
  });

  testWidgets('segments scale down instead of overflowing a narrow width', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        SizedBox(
          width: 160,
          child: UiSegmentedToggle<String>(
            activeValue: 'a',
            onChanged: (_) {},
            options: const [
              UiSegmentedOption(value: 'a', label: 'Public'),
              UiSegmentedOption(value: 'b', label: 'Friends'),
              UiSegmentedOption(value: 'c', label: 'Private'),
            ],
          ),
        ),
        Brightness.light,
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('segments share the track width equally by default', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        const SizedBox(
          width: 300,
          child: UiSegmentedToggle<String>(
            options: _options,
            activeValue: 'day',
          ),
        ),
        Brightness.light,
      ),
    );
    final widths = [
      for (final label in ['Day', 'Week', 'Month'])
        tester
            .getSize(
              find.ancestor(
                of: find.text(label),
                matching: find.byType(AnimatedContainer),
              ),
            )
            .width,
    ];
    expect(tester.getSize(find.byType(UiSegmentedToggle<String>)).width, 300);
    for (final w in widths) {
      expect(w, closeTo(widths.first, 0.01));
      expect(w, closeTo(94, 3));
    }
  });

  testWidgets('expand false shrinks to content', (tester) async {
    await tester.pumpWidget(
      themedHost(
        const SizedBox(
          width: 300,
          child: Align(
            alignment: Alignment.centerLeft,
            child: UiSegmentedToggle<String>(
              options: _options,
              activeValue: 'day',
              expand: false,
            ),
          ),
        ),
        Brightness.light,
      ),
    );
    expect(
      tester.getSize(find.byType(UiSegmentedToggle<String>)).width,
      lessThan(300),
    );
  });
}
