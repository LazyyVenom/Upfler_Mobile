import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_month_calendar.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

void main() {
  testWidgets('completed two-digit days fit their cells at 402dp', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(402, 874);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final days = {
      for (var d = 10; d <= 28; d++)
        '2026-10-$d': const HabitDayStat(
          value: 5,
          status: HabitLogStatus.complete,
        ),
    };
    final stats = HabitStats(
      habitId: 'h1',
      startDate: '2026-10-01',
      endDate: '2026-10-31',
      data: const {},
      days: days,
      totalCount: days.length,
      streak: 3,
      longestStreak: 5,
      completionRate: 0.6,
      targetValue: 5,
      targetType: TargetType.daily,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: HabitMonthCalendar(stats: stats, today: '2026-10-28'),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('28'), findsWidgets);
  });
}
