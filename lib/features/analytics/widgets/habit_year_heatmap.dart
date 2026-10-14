import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/features/analytics/widgets/heatmap_legend.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _cellSize = 13.0;
const _cellGap = UiSpace.s1;
const _step = _cellSize + _cellGap;
const _labelWidth = 30.0;
const _monthRowHeight = 22.0;
const _dayLabels = {1: 'Mon', 3: 'Wed', 5: 'Fri'};

class HabitYearHeatmap extends StatefulWidget {
  const HabitYearHeatmap({
    super.key,
    required this.stats,
    this.unitAbbreviation,
  });

  final HabitStats stats;
  final String? unitAbbreviation;

  @override
  State<HabitYearHeatmap> createState() => _HabitYearHeatmapState();
}

class _HabitYearHeatmapState extends State<HabitYearHeatmap> {
  String? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final stats = widget.stats;
    final unit = stats.unitAbbreviation ?? widget.unitAbbreviation ?? '';
    final weeks = buildHeatmapWeeks(stats);
    final markers = heatmapMonthMarkers(weeks);
    final days = [
      for (final week in weeks)
        for (final day in week)
          if (day.inRange) day,
    ];
    final logged = days.where((day) => day.value > 0).toList();
    final totalSum = logged.fold<double>(0, (sum, day) => sum + day.value);
    final peak = days.fold<double>(
      0,
      (max, day) => day.value > max ? day.value : max,
    );
    final completionRate = days.isEmpty
        ? 0
        : (logged.length / days.length * 100).round();
    final activeAverage = logged.isEmpty ? 0.0 : totalSum / logged.length;
    final overallAverage = days.isEmpty ? 0.0 : totalSum / days.length;
    final startYear = parseDateKey(stats.startDate).year;
    final endYear = parseDateKey(stats.endDate).year;
    final yearLabel = startYear == endYear
        ? 'Year $startYear'
        : '$startYear – $endYear';
    final selected = _findDay(days, _selectedDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s2_5,
      children: [
        Wrap(
          spacing: UiSpace.s2,
          runSpacing: UiSpace.s1_5,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            UiText(
              yearLabel,
              size: UiTextSize.sm,
              weight: UiWeight.bold,
              color: ui.text,
            ),
            UiBadge(
              label:
                  '${logged.length} / ${days.length} Days Logged ($completionRate%)',
              variant: UiBadgeVariant.accentSubtle,
              size: UiBadgeSize.xs,
              pill: true,
            ),
          ],
        ),
        Wrap(
          spacing: UiSpace.s3,
          runSpacing: UiSpace.s1,
          children: [
            if (totalSum > 0)
              _Metric(
                icon: FontAwesomeIcons.chartLine,
                label: 'Total:',
                value: '${formatAmount(totalSum)} $unit',
              ),
            if (peak > 0)
              _Metric(
                icon: FontAwesomeIcons.trophy,
                label: 'Peak day:',
                value: '${formatAmount(peak)} $unit',
              ),
          ],
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: _labelWidth,
                child: Column(
                  children: [
                    const SizedBox(height: _monthRowHeight),
                    for (var row = 0; row < 7; row++)
                      SizedBox(
                        height: _step,
                        child: Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: UiSpace.s1_5),
                            child: UiText(
                              _dayLabels[row] ?? '',
                              size: UiTextSize.s9,
                              weight: UiWeight.medium,
                              color: ui.textFaded,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: _monthRowHeight,
                    width: weeks.length * _step,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        for (final marker in markers)
                          Positioned(
                            left: marker.weekIndex * _step,
                            child: UiText(
                              marker.label,
                              size: UiTextSize.s10,
                              weight: UiWeight.semibold,
                              color: ui.textMuted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      for (final week in weeks)
                        Padding(
                          padding: const EdgeInsets.only(right: _cellGap),
                          child: Column(
                            children: [
                              for (final day in week)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: _cellGap,
                                  ),
                                  child: _DayCellBox(
                                    day: day,
                                    selected: _selectedDate == day.date,
                                    onTap: day.inRange
                                        ? () => setState(
                                            () => _selectedDate = day.date,
                                          )
                                        : null,
                                  ),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.only(top: UiSpace.s2),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: ui.border)),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: UiSpace.s3,
            runSpacing: UiSpace.s2,
            children: [
              const HeatmapLegend(),
              Text.rich(
                TextSpan(
                  style: context.text(UiTextSize.s11, color: ui.textMuted),
                  children: [
                    if (activeAverage > 0)
                      TextSpan(
                        text:
                            'Avg on active days: ${formatAmount(activeAverage)} $unit',
                      ),
                    if (overallAverage > 0)
                      TextSpan(
                        text:
                            ' (Daily avg: ${formatAmount(overallAverage)} $unit)',
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (selected != null)
          HeatmapSelectionLabel(
            date: selected.date,
            value: selected.value,
            unit: unit,
          ),
      ],
    );
  }
}

HeatmapDay? _findDay(List<HeatmapDay> days, String? date) {
  if (date == null) {
    return null;
  }
  for (final day in days) {
    if (day.date == date) {
      return day;
    }
  }
  return null;
}

class _DayCellBox extends StatelessWidget {
  const _DayCellBox({required this.day, required this.selected, this.onTap});

  final HeatmapDay day;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    if (!day.inRange) {
      return const SizedBox(width: _cellSize, height: _cellSize);
    }
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: _cellSize,
        height: _cellSize,
        decoration: BoxDecoration(
          color: heatmapCellColor(ui, day.cell),
          borderRadius: UiRadius.brSm,
          border: Border.all(
            color: selected ? ui.accent : ui.border,
            width: selected ? UiBorder.thick : UiBorder.width,
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.label, required this.value});

  final FaIconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: UiSpace.s1,
      children: [
        FaIcon(icon, size: UiIconSize.xs, color: ui.accent),
        UiText(label, size: UiTextSize.s11, color: ui.textMuted),
        UiText(
          value,
          size: UiTextSize.s11,
          weight: UiWeight.bold,
          color: ui.text,
        ),
      ],
    );
  }
}
