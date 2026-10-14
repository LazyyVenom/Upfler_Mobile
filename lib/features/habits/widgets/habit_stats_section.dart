import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/analytics/models/analytics_period.dart';
import 'package:upfler_mobile/features/analytics/providers/habit_stats_provider.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_heatmap_calendar.dart';
import 'package:upfler_mobile/features/analytics/widgets/habit_trend_chart.dart';
import 'package:upfler_mobile/features/analytics/widgets/stat_summary_cards.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
      error: (error, _) => UiEmptyState(
        message: apiErrorMessage(error, 'Failed to load habit stats'),
        messageColor: ui.danger,
        variant: UiEmptyStateVariant.compact,
      ),
      data: (data) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s4,
        children: [
          StatSummaryCards(stats: data),
          UiCard(
            size: UiCardSize.md,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s3,
              children: [
                UiText(
                  'Activity Calendar',
                  size: UiTextSize.sm,
                  weight: UiWeight.bold,
                  color: ui.text,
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
                spacing: UiSpace.s3,
                children: [
                  UiText(
                    unitAbbreviation == null || unitAbbreviation!.isEmpty
                        ? 'Value Over Time'
                        : 'Value Over Time ($unitAbbreviation)',
                    size: UiTextSize.sm,
                    weight: UiWeight.bold,
                    color: ui.text,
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
      spacing: UiSpace.s4,
      children: [UiSkeleton(height: 88), UiSkeleton(height: 200)],
    );
  }
}
