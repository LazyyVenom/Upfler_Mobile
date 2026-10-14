import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
            UiText(
              'Active Habits',
              size: UiTextSize.base,
              weight: UiWeight.bold,
              color: ui.text,
            ),
            const SizedBox(width: UiSpace.s2),
            UiText(
              '${data.rows.length}',
              size: UiTextSize.s11,
              weight: UiWeight.semibold,
              color: ui.textMuted,
            ),
          ],
        ),
        const SizedBox(height: UiSpace.s3),
        for (final row in data.rows)
          Padding(
            padding: const EdgeInsets.only(bottom: UiSpace.s3),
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
                  borderRadius: UiRadius.brLg,
                ),
                child: FaIcon(
                  FontAwesomeIcons.leaf,
                  size: UiIconSize.md,
                  color: color,
                ),
              ),
              const SizedBox(width: UiSpace.s2_5),
              Expanded(
                child: UiText(
                  row.name,
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (row.streak > 0)
                UiBadge(
                  label: '${row.streak}',
                  variant: UiBadgeVariant.warning,
                  size: UiBadgeSize.xs,
                  icon: const FaIcon(
                    FontAwesomeIcons.fire,
                    size: UiIconSize.xs,
                  ),
                ),
            ],
          ),
          const SizedBox(height: UiSpace.s3),
          Row(
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: row.periodValue,
                  max: row.targetValue,
                  size: UiProgressCapsuleSize.sm,
                  color: color,
                ),
              ),
              const SizedBox(width: UiSpace.s2_5),
              UiText(
                '${formatAmount(row.periodValue)}'
                '/${formatAmount(row.targetValue)} $unit',
                size: UiTextSize.xs,
                weight: UiWeight.semibold,
                color: ui.textMuted,
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s2_5),
          Row(
            children: [
              for (final day in last7) ...[
                Container(
                  width: UiSpace.s1_5,
                  height: UiSpace.s3,
                  decoration: BoxDecoration(
                    color: day.isCompleted
                        ? color.withValues(alpha: 0.8)
                        : day.hasLog
                        ? color.withValues(alpha: 0.25)
                        : ui.surfaceOverlay,
                    borderRadius: UiRadius.brFull,
                  ),
                ),
                const SizedBox(width: UiSpace.s1),
              ],
              const Spacer(),
              FaIcon(
                FontAwesomeIcons.arrowRight,
                size: UiIconSize.xs,
                color: ui.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
