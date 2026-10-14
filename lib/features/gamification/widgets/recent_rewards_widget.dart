import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/gamification/models/reward_event.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/progress/widgets/progress_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    final ui = context.ui;
    final rewards = ref.watch(rewardHistoryProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    return ProgressSection(
      heading: 'Recent Rewards',
      child: rewards.when(
        loading: () => _Message(text: 'Loading...', color: ui.textMuted),
        error: (_, _) =>
            _Message(text: 'Could not load rewards', color: ui.textMuted),
        data: (events) {
          if (events.isEmpty) {
            return _Message(text: 'No rewards yet', color: ui.textMuted);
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
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Flexible(
            child: Text(
              _sourceLabels[event.sourceType] ?? event.sourceType,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            DateFormat('MMM d').format(inTimeZone(event.createdAt, timeZone)),
            style: uiTextStyle(
              context,
              fontSize: 11,
              lineHeight: 14,
              color: ui.textFaded,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              rewardSummary(event),
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: uiTextStyle(context, fontSize: 12, lineHeight: 16, color: color),
      ),
    );
  }
}
