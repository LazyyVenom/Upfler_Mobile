import 'dart:math';

import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_overview.dart';

class HabitDayLog {
  const HabitDayLog({
    required this.date,
    required this.dayLabel,
    required this.value,
    required this.target,
    required this.percentage,
    required this.isCompleted,
    required this.hasLog,
  });

  final String date;
  final String dayLabel;
  final double value;
  final double target;
  final int percentage;
  final bool isCompleted;
  final bool hasLog;
}

class MultiHabitRow {
  const MultiHabitRow({
    required this.templateId,
    required this.name,
    required this.unit,
    required this.days,
    required this.colorIndex,
  });

  final String templateId;
  final String name;
  final String unit;
  final List<HabitDayLog> days;
  final int colorIndex;
}

class DailySynergy {
  const DailySynergy({
    required this.date,
    required this.dayNumber,
    required this.dayOfWeek,
    required this.completedCount,
    required this.totalHabits,
    required this.percentage,
    required this.isPerfectDay,
  });

  final String date;
  final String dayNumber;
  final String dayOfWeek;
  final int completedCount;
  final int totalHabits;
  final int percentage;
  final bool isPerfectDay;
}

class MultiHabitAnalyticsData {
  const MultiHabitAnalyticsData({
    required this.rows,
    required this.dailySynergy,
    required this.overallTodayRate,
    required this.todayCompletedCount,
    required this.totalHabitsCount,
  });

  const MultiHabitAnalyticsData.empty()
    : rows = const [],
      dailySynergy = const [],
      overallTodayRate = 0,
      todayCompletedCount = 0,
      totalHabitsCount = 0;

  final List<MultiHabitRow> rows;
  final List<DailySynergy> dailySynergy;
  final int overallTodayRate;
  final int todayCompletedCount;
  final int totalHabitsCount;
}

const multiHabitOverviewDays = 10;

MultiHabitAnalyticsData computeMultiHabitAnalytics(HabitOverview overview) {
  if (overview.habits.isEmpty) return const MultiHabitAnalyticsData.empty();

  final rows = <MultiHabitRow>[
    for (var index = 0; index < overview.habits.length; index++)
      _rowFor(overview.habits[index], index),
  ];

  final dailySynergy = [
    for (final summary in overview.dailySummary)
      DailySynergy(
        date: summary.date,
        dayNumber: DateFormat('d').format(_parseKey(summary.date)),
        dayOfWeek: DateFormat('EEEEE').format(_parseKey(summary.date)),
        completedCount: summary.completedCount,
        totalHabits: summary.totalHabits,
        percentage: summary.percentage,
        isPerfectDay:
            summary.completedCount == summary.totalHabits &&
            summary.totalHabits > 0,
      ),
  ];

  final today = overview.today;
  return MultiHabitAnalyticsData(
    rows: rows,
    dailySynergy: dailySynergy,
    overallTodayRate: (today.rate * 100).round(),
    todayCompletedCount: today.completed,
    totalHabitsCount: today.total,
  );
}

MultiHabitRow _rowFor(OverviewHabit habit, int index) {
  final target = habit.targetValue == 0 ? 1.0 : habit.targetValue;
  final unit = habit.unitAbbreviation ?? '';
  final days = [for (final day in habit.days) _dayLog(day, target)];

  return MultiHabitRow(
    templateId: habit.templateId,
    name: habit.name,
    unit: unit,
    days: days,
    colorIndex: index,
  );
}

HabitDayLog _dayLog(OverviewDay day, double target) {
  final isCompleted = day.status == HabitLogStatus.complete;
  final hasLog = day.value > 0 || day.status != HabitLogStatus.incomplete;
  return HabitDayLog(
    date: day.date,
    dayLabel: DateFormat('EEE d', 'en_US').format(_parseKey(day.date)),
    value: day.value,
    target: target,
    percentage: isCompleted
        ? 100
        : min(100, (day.value / target * 100).round()),
    isCompleted: isCompleted,
    hasLog: hasLog,
  );
}

DateTime _parseKey(String key) => DateTime.parse(key);
