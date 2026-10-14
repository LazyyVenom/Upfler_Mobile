import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class MultiHabitRoutineCards extends StatelessWidget {
  const MultiHabitRoutineCards({super.key, required this.data});

  final MultiHabitAnalyticsData data;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    if (data.rows.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Active Habits',
              style: uiTextStyle(
                context,
                fontSize: 15,
                lineHeight: 20,
                color: ui.text,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${data.rows.length}',
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final row in data.rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _RoutineCard(row: row),
          ),
      ],
    );
  }
}

class _RoutineCard extends StatelessWidget {
  const _RoutineCard({required this.row});

  final MultiHabitRow row;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = habitSeriesColor(ui, row.colorIndex);
    final pct = (row.periodValue / row.targetValue).clamp(0.0, 1.0);
    final unit = row.unit;
    final last7 = row.days.length > 7
        ? row.days.sublist(row.days.length - 7)
        : row.days;

    return UiCard(
      onTap: () => context.push('/h/${row.templateId}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: FaIcon(FontAwesomeIcons.leaf, size: 14, color: color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  row.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 18,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (row.streak > 0)
                UiBadge(
                  label: '${row.streak}',
                  variant: UiBadgeVariant.warning,
                  size: UiBadgeSize.xs,
                  icon: const FaIcon(FontAwesomeIcons.fire, size: 9),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: pct,
                    minHeight: 6,
                    backgroundColor: ui.surfaceOverlay,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${formatAmount(row.periodValue)}'
                '/${formatAmount(row.targetValue)} $unit',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 14,
                  color: ui.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final day in last7) ...[
                Container(
                  width: 6,
                  height: 12,
                  decoration: BoxDecoration(
                    color: day.isCompleted
                        ? color.withValues(alpha: 0.8)
                        : day.hasLog
                        ? color.withValues(alpha: 0.25)
                        : ui.surfaceOverlay,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(width: 4),
              ],
              const Spacer(),
              FaIcon(FontAwesomeIcons.arrowRight, size: 9, color: ui.textMuted),
            ],
          ),
        ],
      ),
    );
  }
}
