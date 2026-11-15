import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every variant in $brightness', (tester) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          ListView(
            shrinkWrap: true,
            children: [
              for (final variant in UiEmptyStateVariant.values)
                UiEmptyState(
                  message: 'Nothing ${variant.name}',
                  detail: 'Detail',
                  icon: FontAwesomeIcons.listCheck,
                  actionLabel: 'Add',
                  onAction: () {},
                  variant: variant,
                ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Nothing box'), findsOneWidget);
      expect(find.text('Nothing compact'), findsOneWidget);
    });
  }

  testWidgets('box variant shows icon, detail and action', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      themedWidgetTestHost(
        UiEmptyState(
          message: 'No tasks',
          detail: 'Create one',
          icon: FontAwesomeIcons.listCheck,
          actionLabel: 'New task',
          onAction: () => taps++,
        ),
      ),
    );
    expect(find.byType(FaIcon), findsOneWidget);
    expect(find.text('Create one'), findsOneWidget);
    await tester.tap(find.text('New task'));
    expect(taps, 1);
  });

  testWidgets('action is hidden without a callback', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiEmptyState(message: 'Empty', actionLabel: 'Add'),
      ),
    );
    expect(find.byType(UiButton), findsNothing);
  });

  testWidgets('compact variant has no border and uses the given color', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiEmptyState(
          message: 'Notice',
          variant: UiEmptyStateVariant.compact,
          messageColor: Color(0xFF000001),
        ),
      ),
    );
    final container = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(UiEmptyState),
            matching: find.byType(Container),
          )
          .first,
    );
    expect(container.decoration, isNull);
    expect(container.padding, const EdgeInsets.symmetric(vertical: 8));
    final text = tester.widget<Text>(find.text('Notice'));
    expect(text.style!.color, const Color(0xFF000001));
    expect(text.style!.fontSize, 12);
  });

  testWidgets('box variant has no border and a circular icon badge', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiEmptyState(
          message: 'Empty',
          description: 'Nothing to see',
          icon: FontAwesomeIcons.inbox,
        ),
      ),
    );
    final containers = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(UiEmptyState),
            matching: find.byType(Container),
          ),
        )
        .toList();
    expect(containers.first.decoration, isNull);
    final badge = containers[1].decoration! as BoxDecoration;
    expect(badge.shape, BoxShape.circle);
    expect(find.text('Nothing to see'), findsOneWidget);
    final title = tester.widget<Text>(find.text('Empty'));
    expect(title.style!.fontWeight, FontWeight.w600);
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'hero variant renders icon box and action icon in $brightness',
      (tester) async {
        var actions = 0;
        await tester.pumpWidget(
          themedWidgetTestHost(
            UiEmptyState(
              message: 'Nothing yet',
              detail: 'Start here',
              icon: FontAwesomeIcons.compass,
              actionLabel: 'Share',
              actionIcon: FontAwesomeIcons.plus,
              onAction: () => actions++,
              variant: UiEmptyStateVariant.hero,
            ),
            brightness: brightness,
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.byType(FaIcon), findsNWidgets(2));
        await tester.tap(find.text('Share'));
        expect(actions, 1);
      },
    );
  }
}
