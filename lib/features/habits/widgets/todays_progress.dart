import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/habits_section_card.dart';
import 'package:upfler_mobile/features/habits/widgets/publishing_type_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/streak_text.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    return HabitsSectionCard(
      heading: "Today's Progress",
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (list.isNotEmpty)
            Text(
              '$completed/${list.length}',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            semanticLabel: 'Edit habits',
            leftIcon: FaIcon(
              FontAwesomeIcons.penToSquare,
              size: 11,
              color: ui.textMuted,
            ),
            onPressed: () => context.go('/habits'),
          ),
        ],
      ),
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
      return Text(
        apiErrorMessage(habits.error!, 'Failed to load habits'),
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.danger,
        ),
      );
    }
    if (habits.isLoading && list.isEmpty) {
      return Text(
        'Loading habit progress...',
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.textMuted,
        ),
      );
    }
    if (list.isEmpty) {
      return Row(
        spacing: 10,
        children: [
          FaIcon(FontAwesomeIcons.bullseye, size: 12, color: ui.accent),
          Expanded(
            child: Text(
              'No habits adopted yet',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
          ),
          UiButton(
            label: 'Adopt',
            variant: UiButtonVariant.secondary,
            size: UiButtonSize.xs,
            leftIcon: FaIcon(FontAwesomeIcons.plus, size: 9, color: ui.accent),
            onPressed: () => context.go('/habits'),
          ),
        ],
      );
    }
    return Column(
      spacing: 6,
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
      onTap: () => context.push('/h/${habit.templateId}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Row(
            spacing: 6,
            children: [
              HabitIcon(name: habit.name, size: 12, color: ui.textMuted),
              Expanded(
                child: Text(
                  habit.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (habit.streak > 0) StreakText(streak: habit.streak),
              PublishingTypeIcon(publishingType: habit.publishingType),
            ],
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: habit.value,
                  max: habit.targetValue,
                ),
              ),
              Text(
                '${formatAmount(habit.value)}/${formatAmount(habit.targetValue)} $unit'
                    .trim(),
                style: uiTextStyle(
                  context,
                  fontSize: 11,
                  lineHeight: 14,
                  color: ui.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
