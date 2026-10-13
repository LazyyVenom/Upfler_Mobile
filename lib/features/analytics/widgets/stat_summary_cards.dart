import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class StatSummaryCards extends StatelessWidget {
  const StatSummaryCards({super.key, required this.stats});

  final HabitStats stats;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final completionPct = (stats.completionRate * 100).round();
    final periodLabel = switch (stats.targetType) {
      TargetType.weekly => 'weeks',
      TargetType.monthly => 'months',
      TargetType.daily => 'days',
    };
    final cards = [
      _StatCard(
        icon: FontAwesomeIcons.fire,
        color: ui.warning,
        label: 'Longest Streak',
        value: formatAmount(stats.longestStreak),
        suffix: periodLabel,
      ),
      _StatCard(
        icon: FontAwesomeIcons.circleCheck,
        color: ui.success,
        label: 'Total Completions',
        value: formatAmount(stats.totalCount),
        suffix: '$periodLabel logged',
      ),
      _StatCard(
        icon: FontAwesomeIcons.chartPie,
        color: ui.accent,
        label: 'Consistency',
        value: '$completionPct%',
        suffix: 'of $periodLabel completed',
      ),
    ];
    return Row(
      spacing: 8,
      children: [for (final card in cards) Expanded(child: card)],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.suffix,
  });

  final FaIconData icon;
  final Color color;
  final String label;
  final String value;
  final String suffix;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: color.withValues(alpha: 0.25)),
                ),
                child: FaIcon(icon, size: 12, color: color),
              ),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Text(
            value,
            style: uiTextStyle(
              context,
              fontSize: 22,
              lineHeight: 24,
              color: ui.text,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            suffix,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: uiTextStyle(
              context,
              fontSize: 11,
              lineHeight: 14,
              color: ui.textFaded,
            ),
          ),
        ],
      ),
    );
  }
}
