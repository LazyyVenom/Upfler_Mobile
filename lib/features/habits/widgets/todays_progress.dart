import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

class TodaysProgress extends ConsumerWidget {
  const TodaysProgress({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(myHabitsProvider);
    final list = habits.value ?? const <UserHabit>[];
    final completed = list
        .where((h) => h.targetValue > 0 && h.value >= h.targetValue)
        .length;
    final ui = context.ui;
    return UiSectionCard(
      heading: "Today's Progress",
      actions: [
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: UiSpace.s1_5,
          children: [
            if (list.isNotEmpty)
              UiText(
                '$completed/${list.length}',
                size: UiTextSize.xs,
                color: ui.textMuted,
              ),
            UiButton(
              iconOnly: true,
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              semanticLabel: 'Edit habits',
              leftIcon: FaIcon(
                FontAwesomeIcons.penToSquare,
                size: UiIconSize.xs,
                color: ui.textMuted,
              ),
              onPressed: () => context.go(todayTabPath('habits')),
            ),
          ],
        ),
      ],
      child: _TodaysProgressBody(habits: habits, list: list),
    );
  }
}

class _TodaysProgressBody extends StatelessWidget {
  const _TodaysProgressBody({required this.habits, required this.list});

  final AsyncValue<List<UserHabit>> habits;
  final List<UserHabit> list;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    if (habits.hasError) {
      return UiEmptyState(
        message: apiErrorMessage(habits.error!, 'Failed to load habits'),
        messageColor: ui.danger,
        variant: UiEmptyStateVariant.compact,
      );
    }
    if (habits.isLoading && list.isEmpty) {
      return const UiEmptyState(
        message: 'Loading habit progress...',
        variant: UiEmptyStateVariant.compact,
      );
    }
    if (list.isEmpty) {
      return Row(
        spacing: UiSpace.s2_5,
        children: [
          FaIcon(
            FontAwesomeIcons.bullseye,
            size: UiIconSize.sm,
            color: ui.accent,
          ),
          Expanded(
            child: UiText(
              'No habits adopted yet',
              size: UiTextSize.xs,
              color: ui.textMuted,
            ),
          ),
          UiButton(
            label: 'Adopt',
            variant: UiButtonVariant.secondary,
            size: UiButtonSize.xs,
            leftIcon: FaIcon(
              FontAwesomeIcons.plus,
              size: UiIconSize.xs,
              color: ui.accent,
            ),
            onPressed: () => context.go(todayTabPath('habits')),
          ),
        ],
      );
    }
    return Column(
      spacing: UiSpace.s1_5,
      children: [for (final habit in list) _ProgressRow(habit: habit)],
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({required this.habit});

  final UserHabit habit;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final percent = habitPercent(habit);
    final unit = habit.unitAbbreviation ?? '';
    return UiCard(
      size: UiCardSize.sm,
      variant: percent >= 100
          ? UiCardVariant.completed
          : UiCardVariant.standard,
      onTap: () => context.push(tabPath(context, 'habits/${habit.templateId}')),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s1_5,
        children: [
          Row(
            spacing: UiSpace.s1_5,
            children: [
              HabitIcon(
                name: habit.name,
                size: UiIconSize.sm,
                color: ui.textMuted,
              ),
              Expanded(
                child: UiText(
                  habit.name,
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (habit.streak > 0)
                UiStreakBadge(
                  streak: habit.streak,
                  size: UiStreakBadgeSize.xs,
                  period: streakPeriodFor(habit.targetType),
                ),
              UiPublishingBadge(type: habit.publishingType),
            ],
          ),
          Row(
            spacing: UiSpace.s2_5,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: habit.value,
                  max: habit.targetValue,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: UiSpace.s1_5,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      UiText(
                        formatAmount(habit.value),
                        size: UiTextSize.xs,
                        weight: UiWeight.semibold,
                        color: ui.text,
                        tabular: true,
                      ),
                      UiText(
                        '/${formatAmount(habit.targetValue)} $unit'.trim(),
                        size: UiTextSize.s11,
                        weight: UiWeight.medium,
                        color: ui.textMuted,
                        tabular: true,
                      ),
                    ],
                  ),
                  if (percent >= 100)
                    FaIcon(
                      FontAwesomeIcons.check,
                      size: UiIconSize.xs,
                      color: ui.accent,
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
