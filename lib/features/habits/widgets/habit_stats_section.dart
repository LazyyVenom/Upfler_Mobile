import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/analytics/models/analytics_period.dart';
import 'package:upfler_mobile/features/analytics/providers/habit_stats_provider.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_heatmap_calendar.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_trend_chart.dart';
import 'package:upfler_mobile/features/analytics/widgets/stat_summary_cards.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class HabitStatsSection extends ConsumerWidget {
  const HabitStatsSection({
    super.key,
    required this.habitId,
    required this.username,
    required this.period,
    required this.today,
    this.unitAbbreviation,
  });

  final String habitId;
  final String? username;
  final AnalyticsPeriod period;
  final String today;
  final String? unitAbbreviation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final stats = ref.watch(
      habitStatsProvider((
        habitId: habitId,
        username: username,
        year: period.year,
        month: period.month,
      )),
    );
    return stats.when(
      loading: () => const _StatsSkeleton(),
      error: (error, _) => Text(
        apiErrorMessage(error, 'Failed to load habit stats'),
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.danger,
        ),
      ),
      data: (data) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          StatSummaryCards(stats: data),
          UiCard(
            size: UiCardSize.md,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text(
                  'Activity Calendar',
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 18,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                HabitHeatmapCalendar(
                  stats: data,
                  today: today,
                  unitAbbreviation: unitAbbreviation,
                ),
              ],
            ),
          ),
          if (data.data.isNotEmpty)
            UiCard(
              size: UiCardSize.md,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Text(
                    unitAbbreviation == null || unitAbbreviation!.isEmpty
                        ? 'Value Over Time'
                        : 'Value Over Time ($unitAbbreviation)',
                    style: uiTextStyle(
                      context,
                      fontSize: 14,
                      lineHeight: 18,
                      color: ui.text,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  HabitTrendChart(
                    data: data.data,
                    unitAbbreviation: unitAbbreviation,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StatsSkeleton extends StatelessWidget {
  const _StatsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: 16,
      children: [UiSkeleton(height: 88), UiSkeleton(height: 200)],
    );
  }
}
