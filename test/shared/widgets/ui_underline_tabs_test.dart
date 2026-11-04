import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_underline_tabs.dart';

import 'widget_test_host.dart';

const _tabs = [
  UiUnderlineTab(value: 'all', label: 'All', count: 12),
  UiUnderlineTab(value: 'open', label: 'Open'),
];

void main() {
  _fillTabsTest();
  for (final brightness in Brightness.values) {
    for (final size in UiUnderlineTabsSize.values) {
      testWidgets('renders ${size.name} in $brightness', (tester) async {
        await tester.pumpWidget(
          themedHost(
            UiUnderlineTabs<String>(
              tabs: _tabs,
              activeValue: 'all',
              onChanged: (_) {},
              size: size,
            ),
            brightness,
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Open'), findsOneWidget);
        expect(find.text('12'), findsOneWidget);
      });
    }
  }

  testWidgets('tap reports the tab value', (tester) async {
    final reported = <String>[];
    await tester.pumpWidget(
      widgetTestHost(
        UiUnderlineTabs<String>(
          tabs: _tabs,
          activeValue: 'all',
          onChanged: reported.add,
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    expect(reported, ['open']);
  });

  testWidgets('active tab draws the bold underline and the accent count', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiUnderlineTabs<String>(
          tabs: _tabs,
          activeValue: 'all',
          onChanged: (_) {},
        ),
      ),
    );
    final ui = UiColors.light();
    final activeTab = tester.widget<AnimatedContainer>(
      find
          .ancestor(
            of: find.text('All'),
            matching: find.byType(AnimatedContainer),
          )
          .first,
    );
    final border = (activeTab.decoration as BoxDecoration).border! as Border;
    expect(border.bottom.width, UiBorder.thick);
    expect(border.bottom.color, ui.bold);
    final count = tester.widget<Text>(find.text('12'));
    expect(count.style?.color, ui.accent);
    expect(count.style?.fontSize, UiTextSize.s11.fontSize);
  });

  testWidgets('disabled tabs ignore taps', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        const UiUnderlineTabs<String>(tabs: _tabs, activeValue: 'all'),
      ),
    );
    await tester.tap(find.text('Open'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('four labelled tabs with counts fit a 390px phone width', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        SizedBox(
          width: 390,
          child: UiUnderlineTabs<String>(
            activeValue: 'all',
            onChanged: (_) {},
            tabs: const [
              UiUnderlineTab(value: 'all', label: 'All', count: 12),
              UiUnderlineTab(value: 'today', label: 'Today', count: 4),
              UiUnderlineTab(value: 'pending', label: 'Pending', count: 9),
              UiUnderlineTab(value: 'completed', label: 'Completed', count: 3),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final scrollable = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView),
    );
    expect(scrollable.scrollDirection, Axis.horizontal);
    await tester.dragFrom(const Offset(300, 20), const Offset(-200, 0));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Completed'), findsOneWidget);
  });
}

void _fillTabsTest() {
  testWidgets('fill keeps every tab inside the width', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const labels = ['Posts', 'Habits', 'Goals', 'Progress', 'Learnings'];
    await tester.pumpWidget(
      widgetTestHost(
        UiUnderlineTabs<String>(
          fill: true,
          tabs: [for (final l in labels) UiUnderlineTab(value: l, label: l)],
          activeValue: 'Progress',
          onChanged: (_) {},
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    for (final l in labels) {
      final rect = tester.getRect(find.text(l));
      expect(rect.left, greaterThanOrEqualTo(0));
      expect(rect.right, lessThanOrEqualTo(320));
    }
  });
}
