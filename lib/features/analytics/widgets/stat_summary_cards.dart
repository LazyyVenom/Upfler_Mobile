import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';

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
      UiStatTile(
        icon: FontAwesomeIcons.fire,
        iconColor: ui.warning,
        iconBox: true,
        label: 'Longest Streak',
        value: formatAmount(stats.longestStreak),
        subLabel: periodLabel,
        subLabelSize: UiTextSize.xs,
        tone: UiStatTileTone.raised,
        padding: const EdgeInsets.all(UiSpace.s4),
        spacing: UiSpace.s2,
        valueSize: UiTextSize.xl2,
        labelSize: UiTextSize.xs,
      ),
      UiStatTile(
        icon: FontAwesomeIcons.circleCheck,
        iconColor: ui.success,
        iconBox: true,
        label: 'Total Completions',
        value: formatAmount(stats.totalCount),
        subLabel: '$periodLabel logged',
        subLabelSize: UiTextSize.xs,
        tone: UiStatTileTone.raised,
        padding: const EdgeInsets.all(UiSpace.s4),
        spacing: UiSpace.s2,
        valueSize: UiTextSize.xl2,
        labelSize: UiTextSize.xs,
      ),
      UiStatTile(
        icon: FontAwesomeIcons.chartPie,
        iconColor: ui.accent,
        iconBox: true,
        label: 'Consistency',
        value: '$completionPct%',
        subLabel: 'of $periodLabel completed',
        subLabelSize: UiTextSize.xs,
        tone: UiStatTileTone.raised,
        padding: const EdgeInsets.all(UiSpace.s4),
        spacing: UiSpace.s2,
        valueSize: UiTextSize.xl2,
        labelSize: UiTextSize.xs,
      ),
    ];
    return Row(
      spacing: UiSpace.s2,
      children: [for (final card in cards) Expanded(child: card)],
    );
  }
}
