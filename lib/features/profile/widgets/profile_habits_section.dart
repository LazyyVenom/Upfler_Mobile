import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/profile/utils/profile_habit_link.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

class ProfileHabitsSection extends StatelessWidget {
  const ProfileHabitsSection({
    super.key,
    required this.habits,
    required this.isOwner,
    required this.username,
  });

  final List<UserHabit> habits;
  final bool isOwner;
  final String username;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final completed = habits
        .where(
          (habit) => habit.targetValue > 0 && habit.value >= habit.targetValue,
        )
        .length;
    return UiSectionCard(
      heading: 'Habits Progress',
      count: habits.isEmpty ? null : '$completed/${habits.length}',
      actions: [
        if (isOwner)
          UiPressable(
            onTap: () => context.go(todayTabPath('habits')),
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(UiSpace.s1),
              child: FaIcon(
                FontAwesomeIcons.penToSquare,
                size: UiIconSize.sm,
                color: pressed ? ui.text : ui.textMuted,
              ),
            ),
          ),
      ],
      child: habits.isEmpty
          ? const UiEmptyState(
              message: 'No active habit tracking yet.',
              variant: UiEmptyStateVariant.compact,
            )
          : Column(
              spacing: UiSpace.s2,
              children: [
                for (final habit in habits)
                  _HabitProgressRow(
                    habit: habit,
                    isOwner: isOwner,
                    username: username,
                  ),
              ],
            ),
    );
  }
}

class _HabitProgressRow extends StatelessWidget {
  const _HabitProgressRow({
    required this.habit,
    required this.isOwner,
    required this.username,
  });

  final UserHabit habit;
  final bool isOwner;
  final String username;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final unit = habit.unitAbbreviation ?? '';
    return UiCard(
      onTap: () => context.push(
        tabPath(
          context,
          profileHabitPath(
            habit.templateId,
            username: isOwner ? null : username,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiText(
                  habit.name,
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isOwner) UiPublishingBadge(type: habit.publishingType),
              UiStreakBadge(
                streak: habit.streak,
                size: UiStreakBadgeSize.xs,
                period: streakPeriodFor(habit.targetType),
              ),
            ],
          ),
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: habit.value,
                  max: habit.targetValue <= 0 ? 1 : habit.targetValue,
                  size: UiProgressCapsuleSize.sm,
                ),
              ),
              UiText(
                '${habit.value} / ${habit.targetValue} $unit'.trim(),
                size: UiTextSize.s11,
                color: ui.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
