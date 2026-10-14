import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitProgressCard extends StatelessWidget {
  const HabitProgressCard({super.key, required this.habit});

  final UserHabit habit;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final periodLabel = switch (habit.targetType) {
      TargetType.daily => 'Today',
      TargetType.weekly => 'This week',
      TargetType.monthly => 'This month',
    };
    final unit = habit.unitAbbreviation ?? '';
    final reached = habit.value >= habit.targetValue;
    return UiCard(
      size: UiCardSize.md,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  spacing: UiSpace.s2,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.calendarCheck,
                      size: UiIconSize.md,
                      color: ui.accent,
                    ),
                    Flexible(
                      child: UiText(
                        'Your Current Progress',
                        size: UiTextSize.base,
                        weight: UiWeight.bold,
                        color: ui.text,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              if (habit.streak > 0)
                UiBadge(
                  label: '${habit.streak} streak',
                  variant: UiBadgeVariant.warning,
                  icon: const FaIcon(
                    FontAwesomeIcons.fire,
                    size: UiIconSize.sm,
                  ),
                ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s1_5,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: context.text(
                          UiTextSize.xs,
                          weight: UiWeight.medium,
                          color: ui.textMuted,
                        ),
                        children: [
                          TextSpan(text: '$periodLabel: '),
                          TextSpan(
                            text: formatAmount(habit.value),
                            style: context.text(
                              UiTextSize.sm,
                              weight: UiWeight.bold,
                              color: ui.text,
                            ),
                          ),
                          TextSpan(
                            text: ' / ${formatAmount(habit.targetValue)} $unit',
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (reached)
                    FaIcon(
                      FontAwesomeIcons.check,
                      size: UiIconSize.sm,
                      color: ui.accent,
                    ),
                ],
              ),
              UiProgressCapsule(
                value: habit.value,
                max: habit.targetValue,
                size: UiProgressCapsuleSize.sm,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
