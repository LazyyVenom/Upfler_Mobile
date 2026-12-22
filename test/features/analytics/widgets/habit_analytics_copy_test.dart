import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_heatmap_calendar.dart';
import 'package:upfler_mobile/features/analytics/widgets/stat_summary_cards.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';

import '../../../shared/widgets/test_app.dart';

HabitStats _stats({
  String start = '2026-01-01',
  String end = '2026-12-31',
  Map<String, HabitDayStat> days = const {},
  int total = 4,
  TargetType type = TargetType.daily,
}) => HabitStats(
  habitId: 'h1',
  startDate: start,
  endDate: end,
  data: const {},
  days: days,
  totalCount: total,
  streak: 1,
  longestStreak: 3,
  completionRate: 0.5,
  targetValue: 5,
  targetType: type,
  unitAbbreviation: 'km',
);

const _logged = {
  '2026-10-12': HabitDayStat(value: 5, status: HabitLogStatus.complete),
  '2026-10-13': HabitDayStat(value: 2, status: HabitLogStatus.incomplete),
};

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(402, 874);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(testApp(home: SingleChildScrollView(child: child)));
}

void main() {
  for (final (type, total, noun) in [
    (TargetType.daily, 4, 'days'),
    (TargetType.weekly, 1, 'week'),
    (TargetType.monthly, 2, 'months'),
  ]) {
    testWidgets('the completed card counts $total $noun', (tester) async {
      await _pump(
        tester,
        StatSummaryCards(
          stats: _stats(total: total, type: type),
        ),
      );

      final completed = find.widgetWithText(UiStatTile, 'Completed');
      expect(
        find.descendant(of: completed, matching: find.text('$total')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: completed, matching: find.text(noun)),
        findsOneWidget,
      );
      final heights = {
        for (final element in find.byType(UiStatTile).evaluate())
          element.size!.height,
      };
      expect(heights, hasLength(1));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the year view shows one average and no repeated year', (
    tester,
  ) async {
    await _pump(
      tester,
      HabitHeatmapCalendar(
        stats: _stats(days: _logged),
        today: '2026-10-14',
      ),
    );

    expect(find.text('Avg on active days: 3.5 km'), findsOneWidget);
    expect(find.textContaining('Daily avg'), findsNothing);
    expect(find.textContaining('2026'), findsNothing);
    expect(find.text('7 km'), findsOneWidget);
    expect(find.text('Less'), findsOneWidget);
  });

  testWidgets('a range across two years keeps its label', (tester) async {
    await _pump(
      tester,
      HabitHeatmapCalendar(
        stats: _stats(start: '2025-11-01', end: '2026-10-31'),
        today: '2026-10-14',
      ),
    );

    expect(find.text('2025 – 2026'), findsOneWidget);
    expect(find.text('Total:'), findsNothing);
  });

  testWidgets('an empty month starts at the weekday row', (tester) async {
    await _pump(
      tester,
      HabitHeatmapCalendar(
        stats: _stats(start: '2026-10-01', end: '2026-10-31'),
        today: '2026-10-14',
      ),
    );

    expect(find.textContaining('October'), findsNothing);
    expect(find.text('Total:'), findsNothing);
    expect(tester.getTopLeft(find.text('SUN')).dy, 0);
  });
}
