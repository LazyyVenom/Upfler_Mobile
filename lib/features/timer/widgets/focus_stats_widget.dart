import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_empty_state.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_panel.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      return FocusPanel(
        heading: 'Focus Time',
        child: error != null && !loading
            ? FocusEmptyState(
                message: error,
                actionLabel: 'Retry',
                onAction: () =>
                    ref.read(focusSessionsProvider.notifier).fetchStats(),
              )
            : const FocusEmptyState(message: 'Loading...'),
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

    return FocusPanel(
      heading: 'Focus Time',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: _StatTile(
                  label: 'Today',
                  value: formatDuration(todaySeconds),
                ),
              ),
              Expanded(
                child: _StatTile(
                  label: '$focusStatsDays days',
                  value: formatDuration(stats.totalSeconds),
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
                    child: Text(
                      row.name,
                      maxLines: 1,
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
                  Text(
                    formatDuration(row.seconds),
                    style: uiTextStyle(
                      context,
                      fontSize: 11,
                      lineHeight: 14,
                      color: ui.textMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Text(
            label,
            style: uiTextStyle(
              context,
              fontSize: 11,
              lineHeight: 14,
              color: ui.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: uiTextStyle(
              context,
              fontSize: 16,
              lineHeight: 22,
              color: ui.text,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
