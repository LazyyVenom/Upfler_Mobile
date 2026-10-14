import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/features/analytics/widgets/heatmap_legend.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const _weekdayLabels = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
const _monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

class _CalendarDay {
  const _CalendarDay({
    required this.dayNumber,
    required this.date,
    required this.value,
    required this.cell,
    required this.isCompleted,
    required this.isToday,
    required this.isFuture,
  });

  final int dayNumber;
  final String date;
  final double value;
  final DayCell cell;
  final bool isCompleted;
  final bool isToday;
  final bool isFuture;
}

class HabitMonthCalendar extends StatefulWidget {
  const HabitMonthCalendar({
    super.key,
    required this.stats,
    required this.today,
    this.unitAbbreviation,
  });

  final HabitStats stats;
  final String today;
  final String? unitAbbreviation;

  @override
  State<HabitMonthCalendar> createState() => _HabitMonthCalendarState();
}

class _HabitMonthCalendarState extends State<HabitMonthCalendar> {
  String? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final stats = widget.stats;
    final unit = stats.unitAbbreviation ?? widget.unitAbbreviation ?? '';
    final start = parseDateKey(stats.startDate);
    final year = start.year;
    final month = start.month;
    final firstWeekday = DateTime.utc(year, month, 1).weekday % 7;
    final daysInMonth = DateTime.utc(year, month + 1, 0).day;
    final prevMonthDays = DateTime.utc(year, month, 0).day;
    final trailing = (7 - (firstWeekday + daysInMonth) % 7) % 7;

    final days = <_CalendarDay>[];
    var completedCount = 0;
    var elapsedCount = 0;
    var activeCount = 0;
    var totalSum = 0.0;
    for (var day = 1; day <= daysInMonth; day++) {
      final date = dateKey(DateTime.utc(year, month, day));
      final dayStat = stats.days[date];
      final value = dayValueOf(stats, date);
      final isCompleted = dayStat?.status == HabitLogStatus.complete;
      if (isCompleted) {
        completedCount++;
      }
      if (date.compareTo(widget.today) <= 0) {
        elapsedCount++;
      }
      if (value > 0) {
        activeCount++;
        totalSum += value;
      }
      days.add(
        _CalendarDay(
          dayNumber: day,
          date: date,
          value: value,
          cell: resolveDayCell(dayStat, stats.targetValue),
          isCompleted: isCompleted,
          isToday: date == widget.today,
          isFuture: date.compareTo(widget.today) > 0,
        ),
      );
    }
    final completionRate = elapsedCount == 0
        ? 0
        : (completedCount / elapsedCount * 100).round();
    final activeAverage = activeCount == 0 ? 0.0 : totalSum / activeCount;

    final slots = <Widget>[
      for (var i = 0; i < firstWeekday; i++)
        _FadedSlot(label: '${prevMonthDays - firstWeekday + 1 + i}'),
      for (final day in days)
        _DaySlot(
          day: day,
          selected: _selectedDate == day.date,
          onTap: () => setState(() => _selectedDate = day.date),
        ),
      for (var i = 0; i < trailing; i++) _FadedSlot(label: '${i + 1}'),
    ];
    final rows = <Widget>[
      for (var i = 0; i < slots.length; i += 7)
        Row(
          spacing: 6,
          children: [
            for (final slot in slots.skip(i).take(7)) Expanded(child: slot),
          ],
        ),
    ];

    _CalendarDay? selectedDay;
    for (final day in days) {
      if (day.date == _selectedDate) {
        selectedDay = day;
      }
    }
    final captionStyle = uiTextStyle(
      context,
      fontSize: 11,
      lineHeight: 14,
      color: ui.textMuted,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '${_monthNames[month - 1]} $year',
              style: uiTextStyle(
                context,
                fontSize: 14,
                lineHeight: 18,
                color: ui.text,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: ui.accentMuted,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: ui.accent.withValues(alpha: 0.2)),
              ),
              child: Text(
                '$completedCount / $elapsedCount Days ($completionRate%)',
                style: uiTextStyle(
                  context,
                  fontSize: 11,
                  lineHeight: 14,
                  color: ui.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (totalSum > 0)
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: [
                  FaIcon(
                    FontAwesomeIcons.chartLine,
                    size: 10,
                    color: ui.accent,
                  ),
                  Text('Total:', style: captionStyle),
                  Text(
                    '${formatAmount(totalSum)} $unit',
                    style: captionStyle.copyWith(
                      color: ui.text,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
          ],
        ),
        Row(
          spacing: 6,
          children: [
            for (final label in _weekdayLabels)
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: uiTextStyle(
                    context,
                    fontSize: 10,
                    lineHeight: 12,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        Column(spacing: 6, children: rows),
        Container(
          padding: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: ui.border)),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              const HeatmapLegend(),
              if (activeAverage > 0)
                Text(
                  'Avg on active days: ${formatAmount(activeAverage)} $unit',
                  style: captionStyle,
                ),
            ],
          ),
        ),
        if (selectedDay != null)
          HeatmapSelectionLabel(
            date: selectedDay.date,
            value: selectedDay.value,
            unit: unit,
          ),
      ],
    );
  }
}

class _DaySlot extends StatelessWidget {
  const _DaySlot({
    required this.day,
    required this.selected,
    required this.onTap,
  });

  final _CalendarDay day;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final level = day.cell.level;
    final onFill = day.cell.skipped
        ? ui.text
        : level >= 4
        ? ui.accentContrast
        : ui.text;
    final numberColor = day.isToday
        ? ui.accent
        : day.isCompleted
        ? onFill
        : ui.textMuted;
    return Opacity(
      opacity: day.isFuture ? 0.4 : 1,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: heatmapCellColor(ui, day.cell),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: day.isToday || selected ? ui.accent : ui.border,
              width: day.isToday || selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${day.dayNumber}',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 14,
                  color: numberColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (day.isCompleted)
                FaIcon(FontAwesomeIcons.check, size: 9, color: onFill)
              else if (day.isToday)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: ui.accent,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FadedSlot extends StatelessWidget {
  const _FadedSlot({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Opacity(
      opacity: 0.2,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: ui.surfaceRaised,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ui.border),
        ),
        child: Text(
          label,
          style: uiTextStyle(
            context,
            fontSize: 10,
            lineHeight: 12,
            color: ui.textFaded,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
