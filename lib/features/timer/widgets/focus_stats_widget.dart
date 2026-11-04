import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
    final timeZone = ref.watch(profileTimeZoneProvider);

    if (stats == null) {
      if (error != null && !loading) {
        return UiEmptyState(
          message: error,
          actionLabel: 'Retry',
          onAction: () => ref.read(focusSessionsProvider.notifier).fetchStats(),
        );
      }
      return const UiSkeleton(
        width: double.infinity,
        height: 48,
        radius: UiRadius.xl,
      );
    }

    final today = todayKey(timeZone);
    final day = stats.byDay.where((d) => d.date == today).firstOrNull;
    final sessions = day?.sessions ?? 0;
    final minutes = (day?.seconds ?? 0) ~/ 60;

    return UiCard(
      size: UiCardSize.sm,
      child: UiText(
        'Today \u00b7 $sessions ${sessions == 1 ? 'session' : 'sessions'} \u00b7 $minutes min',
        size: UiTextSize.sm,
        weight: UiWeight.medium,
        color: ui.text,
      ),
    );
  }
}
