import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/widgets/streak_text.dart';
import 'package:upfler_mobile/features/profile/utils/profile_habit_link.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
            onTap: () => context.go('/habits'),
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(4),
              child: FaIcon(
                FontAwesomeIcons.penToSquare,
                size: 12,
                color: pressed ? ui.text : ui.textMuted,
              ),
            ),
          ),
      ],
      child: habits.isEmpty
          ? const _EmptyNotice(text: 'No active habit tracking yet.')
          : Column(
              spacing: 8,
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
    return UiPressable(
      onTap: () => context.push(
        profileHabitPath(habit.templateId, username: isOwner ? null : username),
      ),
      builder: (context, pressed) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: pressed ? ui.hover : ui.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ui.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(
                    habit.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: uiTextStyle(
                      context,
                      fontSize: 13,
                      lineHeight: 18,
                      color: ui.textHeading,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (isOwner) UiPublishingBadge(type: habit.publishingType),
                StreakText(streak: habit.streak),
              ],
            ),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: UiProgressCapsule(
                    value: habit.value,
                    max: habit.targetValue <= 0 ? 1 : habit.targetValue,
                    size: UiProgressCapsuleSize.sm,
                  ),
                ),
                Text(
                  '${habit.value} / ${habit.targetValue} $unit'.trim(),
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyNotice extends StatelessWidget {
  const _EmptyNotice({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: Text(
          text,
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: context.ui.textMuted,
          ),
        ),
      ),
    );
  }
}
