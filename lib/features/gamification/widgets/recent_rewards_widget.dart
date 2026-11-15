import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/gamification/models/reward_event.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

const _sourceLabels = <String, String>{
  'TASK_COMPLETE': 'Task',
  'HABIT_COMPLETE': 'Habit',
  'STREAK_DAY': 'Streak',
  'LEARNING_CREATE': 'Learning',
  'FOCUS_SESSION': 'Focus',
  'LEVEL_UP': 'Level up',
  'STARTER_PACK': 'Starter pack',
};

const _cappedSources = <String>{
  'TASK_COMPLETE',
  'HABIT_COMPLETE',
  'LEARNING_CREATE',
  'FOCUS_SESSION',
};

String _signed(int value, String unit) => '${value > 0 ? '+' : ''}$value $unit';

String rewardSummary(RewardEvent event) {
  final parts = <String>[
    if (event.xp != 0) _signed(event.xp, 'XP'),
    if (event.treats != 0) _signed(event.treats, 'treats'),
    if (event.chestTier != null) '${event.chestTier} chest',
  ];
  if (parts.isEmpty && event.petXp != 0) {
    parts.add(_signed(event.petXp, 'pet XP'));
  }
  if (parts.isNotEmpty) return parts.join(' · ');
  if (_cappedSources.contains(event.sourceType)) return 'Daily cap reached';
  return event.sourceType == 'STARTER_PACK' ? 'Starter chests' : '';
}

class RecentRewardsWidget extends ConsumerWidget {
  const RecentRewardsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rewards = ref.watch(rewardHistoryProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    return UiSectionCard(
      heading: 'Recent Rewards',
      child: rewards.when(
        loading: () => const UiSkeletonBlock(rows: 3, rowHeight: 36),
        error: (_, _) => const UiEmptyState(
          message: 'Could not load rewards',
          variant: UiEmptyStateVariant.compact,
        ),
        data: (events) {
          if (events.isEmpty) {
            return const UiEmptyState(
              message: 'No rewards yet',
              description: 'Complete habits and tasks to earn XP.',
              icon: FontAwesomeIcons.gift,
              variant: UiEmptyStateVariant.compact,
            );
          }
          return Column(
            children: [
              for (final event in events)
                _RewardRow(
                  key: ValueKey(
                    '${event.sourceType}:${event.sourceId}:${event.createdAt}',
                  ),
                  event: event,
                  timeZone: timeZone,
                ),
            ],
          );
        },
      ),
    );
  }
}

class _RewardRow extends StatelessWidget {
  const _RewardRow({super.key, required this.event, required this.timeZone});

  final RewardEvent event;
  final String timeZone;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UiSpace.s1),
      child: Row(
        children: [
          Flexible(
            child: UiText(
              _sourceLabels[event.sourceType] ?? event.sourceType,
              size: UiTextSize.xs,
              weight: UiWeight.medium,
              color: ui.text,
              maxLines: 1,
            ),
          ),
          const SizedBox(width: UiSpace.s2),
          UiText(
            DateFormat('MMM d').format(inTimeZone(event.createdAt, timeZone)),
            size: UiTextSize.s11,
            color: ui.textFaded,
          ),
          const Spacer(),
          Flexible(
            child: UiText(
              rewardSummary(event),
              size: UiTextSize.s11,
              align: TextAlign.right,
              color: ui.textMuted,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
