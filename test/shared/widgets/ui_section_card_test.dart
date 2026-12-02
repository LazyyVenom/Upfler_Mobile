import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders heading, count, icon and actions in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          const UiSectionCard(
            heading: 'Habits',
            icon: FontAwesomeIcons.listCheck,
            count: '2/5',
            actions: [Icon(Icons.add, key: Key('action'))],
            child: Text('Body'),
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Habits'), findsOneWidget);
      expect(find.text('2/5'), findsOneWidget);
      expect(find.byType(FaIcon), findsOneWidget);
      expect(find.byKey(const Key('action')), findsOneWidget);
      expect(find.text('Body'), findsOneWidget);
    });
  }

  testWidgets(
    'actions sit at the right edge with the count beside the heading',
    (tester) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          const UiSectionCard(
            heading: 'Progress',
            count: '3',
            actions: [SizedBox(key: Key('action'), width: 40, height: 20)],
            child: Text('Body'),
          ),
        ),
      );
      final card = tester.getRect(find.byType(UiSectionCard));
      final action = tester.getRect(find.byKey(const Key('action')));
      final heading = tester.getRect(find.text('Progress'));
      final count = tester.getRect(find.text('3'));
      expect(card.right - action.right, lessThan(20));
      expect(count.left - heading.right, lessThan(20));
    },
  );

  testWidgets('heading uses the website section title size and radius', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiSectionCard(heading: 'Goals', child: Text('Body')),
      ),
    );
    final text = tester.widget<Text>(find.text('Goals'));
    expect(text.style!.fontSize, 14);
    expect(text.style!.fontWeight, FontWeight.w600);
    final container = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(UiSectionCard),
            matching: find.byType(Container),
          )
          .first,
    );
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.borderRadius, UiRadius.brXl2);
    expect(container.padding, const EdgeInsets.all(14));
  });

  testWidgets('omits the count pill and icon when not given', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiSectionCard(heading: 'Plain', child: Text('Body')),
      ),
    );
    expect(find.byType(FaIcon), findsNothing);
    expect(find.text('Plain'), findsOneWidget);
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'danger tone uses the danger border, tint and heading in $brightness',
      (tester) async {
        await tester.pumpWidget(
          themedWidgetTestHost(
            const UiSectionCard(
              tone: UiSectionTone.danger,
              heading: 'Danger Zone',
              icon: FontAwesomeIcons.triangleExclamation,
              child: Text('Body'),
            ),
            brightness: brightness,
          ),
        );
        final ui = brightness == Brightness.dark
            ? UiColors.dark()
            : UiColors.light();
        final decoration = tester
            .widgetList<Container>(find.byType(Container))
            .map((c) => c.decoration)
            .whereType<BoxDecoration>()
            .first;
        expect(decoration.color, ui.danger.withValues(alpha: 0.05));
        expect(
          decoration.border,
          Border.all(
            color: ui.danger.withValues(alpha: 0.3),
            width: UiBorder.width,
          ),
        );
        final heading = tester.widget<Text>(find.text('Danger Zone'));
        expect(heading.style?.color, ui.danger);
        expect(heading.style?.fontSize, UiTextSize.base.fontSize);
      },
    );
  }

  for (final brightness in Brightness.values) {
    testWidgets(
      'caption style renders uppercase heading and rows in $brightness',
      (tester) async {
        await tester.pumpWidget(
          themedWidgetTestHost(
            UiSectionCard.caption(
              heading: 'Stats',
              children: const [Text('Row one'), Text('Row two')],
            ),
            brightness: brightness,
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.text('STATS'), findsOneWidget);
        expect(find.text('Row one'), findsOneWidget);
        expect(find.text('Row two'), findsOneWidget);
        expect(find.byType(UiCard), findsOneWidget);
      },
    );
  }
}
