import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/features/progress/widgets/progress_section.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const _nameWidth = 150.0;
const _cellSize = 28.0;
const _cellGap = 6.0;
const _columns = 10;
const _matrixWidth =
    _nameWidth + 8 + _columns * _cellSize + (_columns - 1) * _cellGap;

class MultiHabitConsistencyMatrix extends StatefulWidget {
  const MultiHabitConsistencyMatrix({super.key, required this.data});

  final MultiHabitAnalyticsData data;

  @override
  State<MultiHabitConsistencyMatrix> createState() =>
      _MultiHabitConsistencyMatrixState();
}

class _MultiHabitConsistencyMatrixState
    extends State<MultiHabitConsistencyMatrix> {
  ({MultiHabitRow row, HabitDayLog day})? _selected;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final data = widget.data;
    final selected = _selected;
    return ProgressSection(
      heading: 'Consistency Matrix',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: _matrixWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeaderRow(data: data),
                  for (final row in data.rows)
                    _HabitRow(
                      row: row,
                      selectedDate: selected?.row.templateId == row.templateId
                          ? selected?.day.date
                          : null,
                      onSelect: (day) => setState(() {
                        _selected = (row: row, day: day);
                      }),
                    ),
                  const Divider(height: 16),
                  _SynergyRow(data: data),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (selected != null)
            Text(
              '${selected.row.name} · ${selected.day.date} · '
              '${formatAmount(selected.day.value)}/'
              '${formatAmount(selected.day.target)} '
              '${selected.row.unit} (${selected.day.percentage}%)',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            Text(
              'Tap a cell to see the day details.',
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
              ),
            ),
          const SizedBox(height: 10),
          const _Legend(),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.data});

  final MultiHabitAnalyticsData data;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final days = data.dailySynergy;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: _nameWidth + 8,
            child: Text(
              'Habit',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          for (var i = 0; i < days.length; i++) ...[
            if (i > 0) const SizedBox(width: _cellGap),
            _DayHeader(
              dayOfWeek: days[i].dayOfWeek,
              dayNumber: days[i].dayNumber,
              isToday: i == days.length - 1,
            ),
          ],
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({
    required this.dayOfWeek,
    required this.dayNumber,
    required this.isToday,
  });

  final String dayOfWeek;
  final String dayNumber;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: _cellSize,
      height: _cellSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isToday ? ui.accentMuted : null,
        borderRadius: BorderRadius.circular(6),
        border: isToday
            ? Border.all(color: ui.accent.withValues(alpha: 0.3))
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            dayOfWeek,
            style: uiTextStyle(
              context,
              fontSize: 8,
              lineHeight: 9,
              color: isToday ? ui.accent : ui.textMuted,
            ),
          ),
          Text(
            dayNumber,
            style: uiTextStyle(
              context,
              fontSize: 9,
              lineHeight: 11,
              color: isToday ? ui.accent : ui.textMuted,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _HabitRow extends StatelessWidget {
  const _HabitRow({
    required this.row,
    required this.selectedDate,
    required this.onSelect,
  });

  final MultiHabitRow row;
  final String? selectedDate;
  final ValueChanged<HabitDayLog> onSelect;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = habitSeriesColor(ui, row.colorIndex);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: _nameWidth + 8,
            child: Text(
              row.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          for (var i = 0; i < row.days.length; i++) ...[
            if (i > 0) const SizedBox(width: _cellGap),
            _DayCell(
              day: row.days[i],
              color: color,
              selected: row.days[i].date == selectedDate,
              onTap: () => onSelect(row.days[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final HabitDayLog day;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isPartial = day.hasLog && !day.isCompleted;
    final background = day.isCompleted
        ? color
        : isPartial
        ? color.withValues(alpha: 0.15)
        : ui.surfaceOverlay;
    final foreground = day.isCompleted ? ui.accentContrast : color;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: _cellSize,
        height: _cellSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(6),
          border: selected
              ? Border.all(color: ui.accent, width: 1.5)
              : isPartial
              ? Border.all(color: color.withValues(alpha: 0.3))
              : null,
        ),
        child: day.isCompleted
            ? FaIcon(FontAwesomeIcons.check, size: 10, color: foreground)
            : isPartial
            ? Text(
                '${day.percentage}%',
                style: uiTextStyle(
                  context,
                  fontSize: 8,
                  lineHeight: 10,
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
              )
            : null,
      ),
    );
  }
}

class _SynergyRow extends StatelessWidget {
  const _SynergyRow({required this.data});

  final MultiHabitAnalyticsData data;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      children: [
        SizedBox(
          width: _nameWidth + 8,
          child: Row(
            children: [
              FaIcon(FontAwesomeIcons.fire, size: 12, color: ui.textMuted),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  'Routine Synergy',
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        for (var i = 0; i < data.dailySynergy.length; i++) ...[
          if (i > 0) const SizedBox(width: _cellGap),
          _SynergyCell(summary: data.dailySynergy[i]),
        ],
      ],
    );
  }
}

class _SynergyCell extends StatelessWidget {
  const _SynergyCell({required this.summary});

  final DailySynergy summary;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final Color background;
    final Color foreground;
    final Border? border;
    if (summary.isPerfectDay) {
      background = ui.accent;
      foreground = ui.accentContrast;
      border = null;
    } else if (summary.percentage >= 50) {
      background = ui.accentMuted;
      foreground = ui.accent;
      border = Border.all(color: ui.accent.withValues(alpha: 0.3));
    } else if (summary.completedCount > 0) {
      background = ui.surfaceOverlay;
      foreground = ui.textSecondary;
      border = Border.all(color: ui.border);
    } else {
      background = ui.surfaceOverlay.withValues(alpha: 0.3);
      foreground = ui.textMuted;
      border = null;
    }
    return Container(
      width: _cellSize,
      height: _cellSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
        border: border,
      ),
      child: summary.isPerfectDay
          ? FaIcon(FontAwesomeIcons.fire, size: 9, color: foreground)
          : Text(
              '${summary.completedCount}/${summary.totalHabits}',
              style: uiTextStyle(
                context,
                fontSize: 8,
                lineHeight: 10,
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        _LegendItem(label: 'Empty', background: ui.surfaceOverlay),
        _LegendItem(label: 'Partial', background: ui.accentMuted),
        _LegendItem(
          label: 'Completed',
          background: ui.accent,
          icon: FaIcon(
            FontAwesomeIcons.check,
            size: 6,
            color: ui.accentContrast,
          ),
        ),
        _LegendItem(
          label: '100% Synergy',
          background: ui.accent,
          icon: FaIcon(
            FontAwesomeIcons.fire,
            size: 7,
            color: ui.accentContrast,
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.label, required this.background, this.icon});

  final String label;
  final Color background;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: ui.border),
          ),
          child: icon,
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: ui.textMuted,
          ),
        ),
      ],
    );
  }
}
