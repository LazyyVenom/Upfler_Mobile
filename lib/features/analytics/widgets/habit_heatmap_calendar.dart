import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_month_calendar.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_year_heatmap.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';

class HabitHeatmapCalendar extends StatelessWidget {
  const HabitHeatmapCalendar({
    super.key,
    required this.stats,
    required this.today,
    this.unitAbbreviation,
  });

  final HabitStats stats;
  final String today;
  final String? unitAbbreviation;

  @override
  Widget build(BuildContext context) {
    final span =
        parseDateKey(stats.endDate)
            .difference(parseDateKey(stats.startDate))
            .inDays +
        1;
    if (span <= 32) {
      return HabitMonthCalendar(
        stats: stats,
        today: today,
        unitAbbreviation: unitAbbreviation,
      );
    }
    return HabitYearHeatmap(stats: stats, unitAbbreviation: unitAbbreviation);
  }
}
