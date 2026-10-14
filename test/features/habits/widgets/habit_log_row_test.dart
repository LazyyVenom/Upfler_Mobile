import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_row.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import '../../../shared/widgets/widget_test_host.dart';

const _log = HabitLogListItem(
  id: 'log-1',
  templateId: 'tpl-1',
  date: '2026-10-10',
  value: 3,
  status: HabitLogStatus.complete,
  logNote: 'Felt good',
);

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('shows date, value and note in $brightness', (tester) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          HabitLogRow(
            log: _log,
            unit: 'pages',
            deleting: false,
            disabled: false,
            onDelete: () {},
          ),
          brightness: brightness,
        ),
      );
      expect(find.text('Oct 10'), findsOneWidget);
      expect(find.text('3 pages'), findsOneWidget);
      expect(find.text('Felt good'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('delete button fires once and is blocked when disabled', (
    tester,
  ) async {
    var deletes = 0;
    await tester.pumpWidget(
      themedWidgetTestHost(
        HabitLogRow(
          log: _log,
          unit: '',
          deleting: false,
          disabled: false,
          onDelete: () => deletes++,
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel('Delete log'));
    expect(deletes, 1);

    await tester.pumpWidget(
      themedWidgetTestHost(
        HabitLogRow(
          log: _log,
          unit: '',
          deleting: false,
          disabled: true,
          onDelete: () => deletes++,
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel('Delete log'));
    expect(deletes, 1);
    expect(find.byType(UiButton), findsOneWidget);
  });
}
