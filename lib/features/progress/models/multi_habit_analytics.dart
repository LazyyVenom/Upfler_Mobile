import 'dart:math';

import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_overview.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';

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
    required this.targetType,
    required this.targetValue,
    required this.periodValue,
    required this.streak,
    required this.days,
    required this.colorIndex,
  });

  final String templateId;
  final String name;
  final String unit;
  final TargetType targetType;
  final double targetValue;
  final double periodValue;
  final int streak;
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
    required this.pendingCount,
  });

  const MultiHabitAnalyticsData.empty()
    : rows = const [],
      dailySynergy = const [],
      overallTodayRate = 0,
      todayCompletedCount = 0,
      totalHabitsCount = 0,
      pendingCount = 0;

  final List<MultiHabitRow> rows;
  final List<DailySynergy> dailySynergy;
  final int overallTodayRate;
  final int todayCompletedCount;
  final int totalHabitsCount;
  final int pendingCount;
}

const multiHabitOverviewDays = 10;

MultiHabitAnalyticsData computeMultiHabitAnalytics(
  HabitOverview overview,
  List<UserHabit> userHabits,
) {
  if (overview.habits.isEmpty) return const MultiHabitAnalyticsData.empty();

  final rows = <MultiHabitRow>[
    for (var index = 0; index < overview.habits.length; index++)
      _rowFor(overview, overview.habits[index], index, userHabits),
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
    pendingCount: max(0, today.total - today.completed),
  );
}

MultiHabitRow _rowFor(
  HabitOverview overview,
  OverviewHabit habit,
  int index,
  List<UserHabit> userHabits,
) {
  final target = habit.targetValue == 0 ? 1.0 : habit.targetValue;
  final unit = habit.unitAbbreviation ?? '';
  final periodStart = _periodStartKey(overview.endDate, habit.targetType);
  final windowValue = habit.days
      .where((d) => d.date.compareTo(periodStart) >= 0)
      .fold<double>(0, (sum, d) => sum + d.value);
  final progress = userHabits
      .where((h) => h.templateId == habit.templateId)
      .firstOrNull;
  final periodValue =
      progress != null && progress.targetType == habit.targetType
      ? max(progress.value, windowValue)
      : windowValue;

  final days = [for (final day in habit.days) _dayLog(day, target)];

  return MultiHabitRow(
    templateId: habit.templateId,
    name: habit.name,
    unit: unit,
    targetType: habit.targetType,
    targetValue: target,
    periodValue: periodValue,
    streak: habit.streak,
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

String _periodStartKey(String today, TargetType targetType) {
  final date = _parseKey(today);
  final DateTime start = switch (targetType) {
    TargetType.weekly => date.subtract(Duration(days: date.weekday - 1)),
    TargetType.monthly => DateTime(date.year, date.month),
    TargetType.daily => date,
  };
  return DateFormat('yyyy-MM-dd').format(start);
}

DateTime _parseKey(String key) => DateTime.parse(key);
