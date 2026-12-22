import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _maxCell = 28.0;
const _gap = 3.0;
const _nameGap = UiSpace.s2;
const _minName = 64.0;
final _dayFormat = DateFormat('MMM d');

class _Metrics {
  const _Metrics({required this.name, required this.cell});

  factory _Metrics.fit(double available, int columns) {
    final gaps = (columns - 1) * _gap;
    final cell = ((available - _minName - _nameGap - gaps) / columns).clamp(
      0.0,
      _maxCell,
    );
    return _Metrics(
      name: available - _nameGap - gaps - columns * cell,
      cell: cell,
    );
  }

  final double name;
  final double cell;

  double get nameColumn => name + _nameGap;
}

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
    return UiSectionCard(
      heading: 'Consistency',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = data.dailySynergy.length;
              final m = _Metrics.fit(constraints.maxWidth, columns);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeaderRow(data: data, m: m),
                  for (final row in data.rows)
                    _HabitRow(
                      m: m,
                      row: row,
                      selectedDate: selected?.row.templateId == row.templateId
                          ? selected?.day.date
                          : null,
                      onSelect: (day) => setState(() {
                        _selected = (row: row, day: day);
                      }),
                    ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: UiSpace.s2),
                    child: UiDivider(),
                  ),
                  _SynergyRow(data: data, m: m),
                ],
              );
            },
          ),
          const SizedBox(height: UiSpace.s2_5),
          if (selected != null)
            UiText(
              '${selected.row.name} · ${_dayFormat.format(parseDateKey(selected.day.date))} · '
              '${formatAmount(selected.day.value)}/'
              '${formatAmount(selected.day.target)} '
              '${selected.row.unit} (${selected.day.percentage}%)',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.text,
            )
          else
            UiText(
              'Tap a day for details',
              size: UiTextSize.s11,
              color: ui.textMuted,
            ),
          const SizedBox(height: UiSpace.s2_5),
          const _Legend(),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.data, required this.m});

  final MultiHabitAnalyticsData data;
  final _Metrics m;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final days = data.dailySynergy;
    return Padding(
      padding: const EdgeInsets.only(bottom: UiSpace.s1_5),
      child: Row(
        children: [
          SizedBox(
            width: m.nameColumn,
            child: UiText(
              'Habit',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.textMuted,
            ),
          ),
          for (var i = 0; i < days.length; i++) ...[
            if (i > 0) const SizedBox(width: _gap),
            _DayHeader(
              m: m,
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
    required this.m,
    required this.dayOfWeek,
    required this.dayNumber,
    required this.isToday,
  });

  final _Metrics m;
  final String dayOfWeek;
  final String dayNumber;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: m.cell,
      padding: const EdgeInsets.symmetric(vertical: UiSpace.s1),
      decoration: BoxDecoration(
        color: isToday ? ui.accentMuted : null,
        borderRadius: UiRadius.brMd,
        border: isToday
            ? Border.all(color: ui.accent.withValues(alpha: 0.3))
            : null,
      ),
      child: _FitText(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UiText(
              dayOfWeek,
              size: UiTextSize.s8,
              color: isToday ? ui.accent : ui.textMuted,
            ),
            UiText(
              dayNumber,
              size: UiTextSize.s9,
              weight: UiWeight.bold,
              color: isToday ? ui.accent : ui.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _FitText extends StatelessWidget {
  const _FitText({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UiSpace.s0_5),
      child: FittedBox(fit: BoxFit.scaleDown, child: child),
    );
  }
}

class _HabitRow extends StatelessWidget {
  const _HabitRow({
    required this.m,
    required this.row,
    required this.selectedDate,
    required this.onSelect,
  });

  final _Metrics m;
  final MultiHabitRow row;
  final String? selectedDate;
  final ValueChanged<HabitDayLog> onSelect;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = habitSeriesColor(ui, row.colorIndex);
    return Row(
      children: [
        Semantics(
          button: true,
          child: UiPressable(
            onTap: () =>
                context.push(tabPath(context, 'habits/${row.templateId}')),
            builder: (context, pressed) => Container(
              width: m.nameColumn,
              constraints: const BoxConstraints(minHeight: UiSpace.s10),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(right: _nameGap),
              child: UiText(
                row.name,
                size: UiTextSize.xs,
                weight: UiWeight.semibold,
                color: pressed ? ui.accent : ui.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
        for (var i = 0; i < row.days.length; i++) ...[
          if (i > 0) const SizedBox(width: _gap),
          _DayCell(
            m: m,
            day: row.days[i],
            color: color,
            selected: row.days[i].date == selectedDate,
            onTap: () => onSelect(row.days[i]),
          ),
        ],
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.m,
    required this.day,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final _Metrics m;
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
        width: m.cell,
        height: m.cell,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: UiRadius.brMd,
          border: selected
              ? Border.all(color: ui.accent, width: UiBorder.thick)
              : isPartial
              ? Border.all(color: color.withValues(alpha: 0.3))
              : null,
        ),
        child: day.isCompleted
            ? FaIcon(
                FontAwesomeIcons.check,
                size: UiIconSize.xs,
                color: foreground,
              )
            : isPartial
            ? _FitText(
                child: UiText(
                  '${day.percentage}%',
                  size: UiTextSize.s8,
                  weight: UiWeight.bold,
                  color: foreground,
                ),
              )
            : null,
      ),
    );
  }
}

class _SynergyRow extends StatelessWidget {
  const _SynergyRow({required this.data, required this.m});

  final MultiHabitAnalyticsData data;
  final _Metrics m;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      children: [
        SizedBox(
          width: m.nameColumn,
          child: Padding(
            padding: const EdgeInsets.only(right: _nameGap),
            child: UiText(
              'All habits',
              size: UiTextSize.xs,
              weight: UiWeight.bold,
              color: ui.text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        for (var i = 0; i < data.dailySynergy.length; i++) ...[
          if (i > 0) const SizedBox(width: _gap),
          _SynergyCell(m: m, summary: data.dailySynergy[i]),
        ],
      ],
    );
  }
}

class _SynergyCell extends StatelessWidget {
  const _SynergyCell({required this.m, required this.summary});

  final _Metrics m;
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
      width: m.cell,
      height: m.cell,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: UiRadius.brMd,
        border: border,
      ),
      child: summary.isPerfectDay
          ? FaIcon(
              FontAwesomeIcons.fire,
              size: UiIconSize.xs,
              color: foreground,
            )
          : _FitText(
              child: UiText(
                '${summary.completedCount}/${summary.totalHabits}',
                size: UiTextSize.s8,
                weight: UiWeight.bold,
                color: foreground,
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
      spacing: UiSpace.s3_5,
      runSpacing: UiSpace.s1_5,
      children: [
        _LegendItem(label: 'Empty', background: ui.surfaceOverlay),
        _LegendItem(label: 'Partial', background: ui.accentMuted),
        _LegendItem(
          label: 'Completed',
          background: ui.accent,
          icon: FaIcon(
            FontAwesomeIcons.check,
            size: UiIconSize.xs,
            color: ui.accentContrast,
          ),
        ),
        _LegendItem(
          label: 'All done',
          background: ui.accent,
          icon: FaIcon(
            FontAwesomeIcons.fire,
            size: UiIconSize.xs,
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
          width: UiSpace.s3,
          height: UiSpace.s3,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background,
            borderRadius: UiRadius.brBase,
            border: Border.all(color: ui.border),
          ),
          child: icon,
        ),
        const SizedBox(width: UiSpace.s1_5),
        UiText(label, size: UiTextSize.s11, color: ui.textMuted),
      ],
    );
  }
}
