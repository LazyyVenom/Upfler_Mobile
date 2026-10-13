import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

class DayCell {
  const DayCell({required this.level, this.skipped = false});

  final int level;
  final bool skipped;

  @override
  bool operator ==(Object other) =>
      other is DayCell && other.level == level && other.skipped == skipped;

  @override
  int get hashCode => Object.hash(level, skipped);
}

class HeatmapDay {
  const HeatmapDay({
    required this.date,
    required this.value,
    required this.inRange,
    required this.cell,
  });

  final String date;
  final double value;
  final bool inRange;
  final DayCell cell;
}

DayCell resolveDayCell(HabitDayStat? day, double target) {
  if (day == null) {
    return const DayCell(level: 0);
  }
  if (day.status == HabitLogStatus.complete) {
    return const DayCell(level: 4);
  }
  if (day.status == HabitLogStatus.skipped) {
    return const DayCell(level: 0, skipped: true);
  }
  if (day.value <= 0 || target <= 0) {
    return const DayCell(level: 0);
  }
  final ratio = day.value / target;
  if (ratio <= 1 / 3) {
    return const DayCell(level: 1);
  }
  if (ratio <= 2 / 3) {
    return const DayCell(level: 2);
  }
  return const DayCell(level: 3);
}

Color heatmapCellColor(UiColors ui, DayCell cell) {
  if (cell.skipped) {
    return ui.surfaceInset;
  }
  return switch (cell.level) {
    0 => ui.hover,
    1 => Color.lerp(ui.surfaceRaised, ui.accent, 0.25)!,
    2 => Color.lerp(ui.surfaceRaised, ui.accent, 0.5)!,
    3 => Color.lerp(ui.surfaceRaised, ui.accent, 0.75)!,
    _ => ui.accent,
  };
}

double dayValueOf(HabitStats stats, String key) =>
    stats.days[key]?.value ?? stats.data[key] ?? 0;

DateTime parseDateKey(String key) {
  final parts = key.split('-').map(int.parse).toList();
  return DateTime.utc(parts[0], parts[1], parts[2]);
}

List<List<HeatmapDay>> buildHeatmapWeeks(HabitStats stats) {
  final start = parseDateKey(stats.startDate);
  final end = parseDateKey(stats.endDate);
  final paddedStart = start.subtract(Duration(days: start.weekday % 7));
  final paddedEnd = end.add(Duration(days: 6 - end.weekday % 7));
  final weeks = <List<HeatmapDay>>[];
  var week = <HeatmapDay>[];
  for (
    var cursor = paddedStart;
    !cursor.isAfter(paddedEnd);
    cursor = cursor.add(const Duration(days: 1))
  ) {
    final key = dateKey(cursor);
    final inRange = !cursor.isBefore(start) && !cursor.isAfter(end);
    week.add(
      HeatmapDay(
        date: key,
        value: inRange ? dayValueOf(stats, key) : 0,
        inRange: inRange,
        cell: inRange
            ? resolveDayCell(stats.days[key], stats.targetValue)
            : const DayCell(level: 0),
      ),
    );
    if (week.length == 7) {
      weeks.add(week);
      week = <HeatmapDay>[];
    }
  }
  return weeks;
}

List<({int weekIndex, String label})> heatmapMonthMarkers(
  List<List<HeatmapDay>> weeks,
) {
  const monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final markers = <({int weekIndex, String label})>[];
  var lastLabeledWeek = -999;
  var lastMonth = -1;
  for (var wi = 0; wi < weeks.length; wi++) {
    final inRange = weeks[wi].where((d) => d.inRange).toList();
    if (inRange.isEmpty) {
      continue;
    }
    final monthStart = inRange.where((d) {
      final date = parseDateKey(d.date);
      return date.day <= 7 && date.month - 1 != lastMonth;
    });
    final anchor = monthStart.isNotEmpty
        ? parseDateKey(monthStart.first.date)
        : parseDateKey(inRange.first.date);
    final month = anchor.month - 1;
    if ((monthStart.isNotEmpty || (month != lastMonth && wi == 0)) &&
        wi - lastLabeledWeek >= 2) {
      markers.add((weekIndex: wi, label: monthNames[month]));
      lastLabeledWeek = wi;
      lastMonth = month;
    }
  }
  return markers;
}
