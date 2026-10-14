import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/story_progress_ring.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitStoriesTray extends StatelessWidget {
  const HabitStoriesTray({super.key, required this.habits, this.onLogHabit});

  final List<UserHabit> habits;
  final ValueChanged<UserHabit>? onLogHabit;

  @override
  Widget build(BuildContext context) {
    if (habits.isEmpty) {
      return const SizedBox.shrink();
    }
    final ui = context.ui;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s1,
        vertical: UiSpace.s1,
      ),
      child: Row(
        spacing: UiSpace.s4,
        children: [
          for (final habit in habits)
            _StoryItem(
              habit: habit,
              onTap: onLogHabit == null ? null : () => onLogHabit!(habit),
              textColor: ui.textMuted,
            ),
        ],
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  const _StoryItem({
    required this.habit,
    required this.onTap,
    required this.textColor,
  });

  final UserHabit habit;
  final VoidCallback? onTap;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final percent = habitPercent(habit);
    final isComplete = percent >= 100;
    final unit = habit.unitAbbreviation ?? '';
    return SizedBox(
      width: UiSpace.s16,
      child: Column(
        spacing: UiSpace.s1_5,
        children: [
          StoryProgressRing(
            percent: percent.toDouble(),
            size: StoryRingSize.lg,
            isComplete: isComplete,
            onTap: onTap,
            icon: HabitIcon(
              name: habit.name,
              size: UiIconSize.xl,
              color: isComplete || percent > 0 ? ui.accent : ui.textMuted,
            ),
          ),
          SizedBox(
            height: UiSpace.s3_5,
            child: isComplete
                ? FaIcon(
                    FontAwesomeIcons.check,
                    size: UiIconSize.xs,
                    color: ui.accent,
                  )
                : UiText(
                    '${formatAmount(habit.value)}/${formatAmount(habit.targetValue)} $unit'
                        .trim(),
                    size: UiTextSize.s10,
                    weight: UiWeight.medium,
                    color: textColor,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    align: TextAlign.center,
                  ),
          ),
        ],
      ),
    );
  }
}
