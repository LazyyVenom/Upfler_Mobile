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
}
