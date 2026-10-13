import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

HabitDayStat _day(double value, HabitLogStatus status) =>
    HabitDayStat(value: value, status: status);

HabitStats _stats({
  required String startDate,
  required String endDate,
  Map<String, HabitDayStat> days = const {},
  Map<String, double> data = const {},
  double targetValue = 9,
}) {
  return HabitStats(
    habitId: 'habit-1',
    startDate: startDate,
    endDate: endDate,
    data: data,
    days: days,
    totalCount: 0,
    streak: 0,
    longestStreak: 0,
    completionRate: 0,
    targetValue: targetValue,
    targetType: TargetType.daily,
    unitAbbreviation: 'gl',
  );
}

void main() {
  group('resolveDayCell', () {
    test('missing day is level 0 and not skipped', () {
      expect(resolveDayCell(null, 8), const DayCell(level: 0));
    });

    test('complete day is level 4 regardless of value', () {
      expect(
        resolveDayCell(_day(1, HabitLogStatus.complete), 8),
        const DayCell(level: 4),
      );
    });

    test('skipped day is level 0 and flagged skipped', () {
      expect(
        resolveDayCell(_day(0, HabitLogStatus.skipped), 8),
        const DayCell(level: 0, skipped: true),
      );
    });

    test('non-positive value or target is level 0', () {
      expect(
        resolveDayCell(_day(0, HabitLogStatus.incomplete), 8),
        const DayCell(level: 0),
      );
      expect(
        resolveDayCell(_day(3, HabitLogStatus.incomplete), 0),
        const DayCell(level: 0),
      );
    });

    test('partial progress is bucketed by thirds of the target', () {
      expect(
        resolveDayCell(_day(2, HabitLogStatus.incomplete), 6),
        const DayCell(level: 1),
      );
      expect(
        resolveDayCell(_day(3, HabitLogStatus.incomplete), 6),
        const DayCell(level: 2),
      );
      expect(
        resolveDayCell(_day(4.5, HabitLogStatus.incomplete), 6),
        const DayCell(level: 3),
      );
    });
  });

  group('heatmapCellColor', () {
    final ui = UiColors.light();

    test('skipped cells use the inset surface', () {
      expect(
        heatmapCellColor(ui, const DayCell(level: 0, skipped: true)),
        ui.surfaceInset,
      );
    });

    test('level 0 uses the hover token and level 4 uses the accent', () {
      expect(heatmapCellColor(ui, const DayCell(level: 0)), ui.hover);
      expect(heatmapCellColor(ui, const DayCell(level: 4)), ui.accent);
    });

    test('intermediate levels blend the accent into the raised surface', () {
      final quarter = heatmapCellColor(ui, const DayCell(level: 1));
      final half = heatmapCellColor(ui, const DayCell(level: 2));
      final threeQuarters = heatmapCellColor(ui, const DayCell(level: 3));
      expect(quarter, Color.lerp(ui.surfaceRaised, ui.accent, 0.25));
      expect(half, Color.lerp(ui.surfaceRaised, ui.accent, 0.5));
      expect(threeQuarters, Color.lerp(ui.surfaceRaised, ui.accent, 0.75));
      expect(quarter, isNot(half));
      expect(half, isNot(threeQuarters));
    });
  });

  group('buildHeatmapWeeks', () {
    test('pads the range to whole Sunday to Saturday weeks', () {
      final weeks = buildHeatmapWeeks(
        _stats(startDate: '2026-10-07', endDate: '2026-10-14'),
      );
      expect(weeks.every((week) => week.length == 7), isTrue);
      expect(weeks.first.first.date, '2026-10-04');
      expect(weeks.last.last.date, '2026-10-17');
      final inRange = [
        for (final week in weeks)
          for (final day in week)
            if (day.inRange) day.date,
      ];
      expect(inRange.first, '2026-10-07');
      expect(inRange.last, '2026-10-14');
      expect(inRange.length, 8);
    });

    test('out of range days carry no value and no cell colour', () {
      final weeks = buildHeatmapWeeks(
        _stats(
          startDate: '2026-10-07',
          endDate: '2026-10-07',
          data: const {'2026-10-04': 5},
        ),
      );
      final padded = weeks.first.first;
      expect(padded.inRange, isFalse);
      expect(padded.value, 0);
      expect(padded.cell, const DayCell(level: 0));
    });

    test('value falls back to the data map when the day record is absent', () {
      final weeks = buildHeatmapWeeks(
        _stats(
          startDate: '2026-10-07',
          endDate: '2026-10-07',
          data: const {'2026-10-07': 2},
          days: const {},
        ),
      );
      final day = weeks.first.firstWhere((d) => d.date == '2026-10-07');
      expect(day.value, 2);
      expect(day.cell, const DayCell(level: 0));
    });
  });

  group('heatmapMonthMarkers', () {
    test('labels each month start with a week index', () {
      final weeks = buildHeatmapWeeks(
        _stats(startDate: '2026-10-01', endDate: '2026-12-31'),
      );
      final markers = heatmapMonthMarkers(weeks);
      expect(markers.map((m) => m.label).toList(), ['Oct', 'Nov', 'Dec']);
      expect(markers.first.weekIndex, 0);
      expect(markers[1].weekIndex - markers[0].weekIndex >= 2, isTrue);
      expect(markers[2].weekIndex - markers[1].weekIndex >= 2, isTrue);
    });

    test('a week labelled by the month that starts inside it', () {
      final weeks = buildHeatmapWeeks(
        _stats(startDate: '2026-09-27', endDate: '2026-10-31'),
      );
      expect(heatmapMonthMarkers(weeks).map((m) => m.label).toList(), ['Oct']);
    });
  });
}
