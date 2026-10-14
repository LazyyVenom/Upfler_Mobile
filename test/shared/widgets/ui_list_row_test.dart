import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_list_row.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders list rows and menu rows in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final destructive in [false, true])
                UiListRow(
                  title: 'Row ${destructive ? 'danger' : 'plain'}',
                  subtitle: 'Sub',
                  destructive: destructive,
                  leading: const Icon(Icons.circle, size: 8),
                  trailing: const Icon(Icons.chevron_right, size: 12),
                  onTap: () {},
                ),
              for (final destructive in [false, true])
                UiMenuRow(
                  label: 'Menu ${destructive ? 'danger' : 'plain'}',
                  icon: FontAwesomeIcons.trash,
                  destructive: destructive,
                  onTap: () {},
                ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Row danger'), findsOneWidget);
      expect(find.text('Menu danger'), findsOneWidget);
    });
  }

  testWidgets('list row fires onTap and shows subtitle and trailing', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      themedWidgetTestHost(
        UiListRow(
          title: 'Log',
          subtitle: 'Note',
          trailing: const Icon(Icons.delete, key: Key('trailing')),
          onTap: () => taps++,
        ),
      ),
    );
    expect(find.text('Note'), findsOneWidget);
    expect(find.byKey(const Key('trailing')), findsOneWidget);
    await tester.tap(find.text('Log'));
    expect(taps, 1);
  });

  testWidgets('destructive list row title uses the danger token', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const UiListRow(title: 'Remove', destructive: true)),
    );
    final ui = tester.element(find.byType(UiListRow)).ui;
    final text = tester.widget<Text>(find.text('Remove'));
    expect(text.style!.color, ui.danger);
  });

  testWidgets(
    'menu row fires onTap, is a labelled button and dims without onTap',
    (tester) async {
      final semantics = tester.ensureSemantics();
      var taps = 0;
      await tester.pumpWidget(
        themedWidgetTestHost(UiMenuRow(label: 'Edit', onTap: () => taps++)),
      );
      final node = tester.getSemantics(find.byType(UiMenuRow));
      expect(node.label, 'Edit');
      expect(node.flagsCollection.isButton, isTrue);
      await tester.tap(find.text('Edit'));
      expect(taps, 1);

      await tester.pumpWidget(
        themedWidgetTestHost(const UiMenuRow(label: 'Locked')),
      );
      final ui = tester.element(find.byType(UiMenuRow)).ui;
      final text = tester.widget<Text>(find.text('Locked'));
      expect(text.style!.color, ui.textFaded);
      semantics.dispose();
    },
  );

  testWidgets('menu row text uses the xs medium website size', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        UiMenuRow(label: 'Delete', destructive: true, onTap: () {}),
      ),
    );
    final text = tester.widget<Text>(find.text('Delete'));
    expect(text.style!.fontSize, 12);
    expect(text.style!.fontWeight, FontWeight.w500);
  });
}
