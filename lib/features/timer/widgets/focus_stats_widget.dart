import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class FocusStatsWidget extends ConsumerWidget {
  const FocusStatsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final stats = ref.watch(focusSessionsProvider.select((s) => s.stats));
    final loading = ref.watch(
      focusSessionsProvider.select((s) => s.statsLoading),
    );
    final error = ref.watch(focusSessionsProvider.select((s) => s.statsError));
    final habits = ref.watch(focusHabitsProvider).value ?? const <UserHabit>[];
    final timeZone = ref.watch(profileTimeZoneProvider);

    if (stats == null) {
      return UiSectionCard(
        heading: 'Focus Time',
        child: error != null && !loading
            ? UiEmptyState(
                message: error,
                actionLabel: 'Retry',
                onAction: () =>
                    ref.read(focusSessionsProvider.notifier).fetchStats(),
              )
            : const UiSkeletonBlock(rows: 2, rowHeight: 48),
      );
    }

    final today = todayKey(timeZone);
    final todaySeconds =
        stats.byDay.where((day) => day.date == today).firstOrNull?.seconds ?? 0;
    final names = {for (final habit in habits) habit.templateId: habit.name};
    final habitRows = [
      for (final row in stats.byHabit)
        if (row.templateId != null && names[row.templateId] != null)
          (name: names[row.templateId]!, seconds: row.seconds),
    ]..sort((a, b) => b.seconds.compareTo(a.seconds));

    return UiSectionCard(
      heading: 'Focus Time',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s2_5,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiStatTile(
                  label: 'Today',
                  value: formatDuration(todaySeconds),
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                ),
              ),
              Expanded(
                child: UiStatTile(
                  label: '$focusStatsDays days',
                  value: formatDuration(stats.totalSeconds),
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                ),
              ),
            ],
          ),
          for (final row in habitRows)
            UiCard(
              size: UiCardSize.sm,
              child: Row(
                children: [
                  Expanded(
                    child: UiText(
                      row.name,
                      size: UiTextSize.xs,
                      weight: UiWeight.bold,
                      maxLines: 1,
                      color: ui.text,
                    ),
                  ),
                  UiText(
                    formatDuration(row.seconds),
                    size: UiTextSize.s11,
                    weight: UiWeight.bold,
                    color: ui.textMuted,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
