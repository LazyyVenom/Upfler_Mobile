import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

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
        height: 88,
        radius: UiRadius.xl,
      );
    }

    final today = todayKey(timeZone);
    final day = stats.byDay.where((d) => d.date == today).firstOrNull;
    final sessions = day?.sessions ?? 0;
    final minutes = (day?.seconds ?? 0) ~/ 60;

    return Row(
      spacing: UiSpace.s3,
      children: [
        Expanded(
          child: UiStatTile(
            label: 'Sessions',
            value: '$sessions',
            icon: FontAwesomeIcons.bolt,
            iconColor: ui.accent,
            align: UiStatTileAlign.center,
            valueSize: UiTextSize.xl,
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s4,
              vertical: UiSpace.s4,
            ),
          ),
        ),
        Expanded(
          child: UiStatTile(
            label: 'Focus time',
            value: '$minutes min',
            icon: FontAwesomeIcons.hourglassHalf,
            iconColor: ui.accent,
            align: UiStatTileAlign.center,
            valueSize: UiTextSize.xl,
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s4,
              vertical: UiSpace.s4,
            ),
          ),
        ),
      ],
    );
  }
}
