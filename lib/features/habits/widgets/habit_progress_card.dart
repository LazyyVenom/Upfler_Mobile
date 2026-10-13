import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    final baseStyle = uiTextStyle(
      context,
      fontSize: 12,
      lineHeight: 16,
      color: ui.textMuted,
      fontWeight: FontWeight.w500,
    );
    return UiCard(
      size: UiCardSize.md,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  spacing: 8,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.calendarCheck,
                      size: 14,
                      color: ui.accent,
                    ),
                    Flexible(
                      child: Text(
                        'Your Current Progress',
                        overflow: TextOverflow.ellipsis,
                        style: uiTextStyle(
                          context,
                          fontSize: 15,
                          lineHeight: 20,
                          color: ui.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (habit.streak > 0)
                UiBadge(
                  label: '${habit.streak} streak',
                  variant: UiBadgeVariant.warning,
                  icon: const FaIcon(FontAwesomeIcons.fire, size: 11),
                ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: baseStyle,
                        children: [
                          TextSpan(text: '$periodLabel: '),
                          TextSpan(
                            text: formatAmount(habit.value),
                            style: TextStyle(
                              color: ui.text,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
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
                    FaIcon(FontAwesomeIcons.check, size: 12, color: ui.accent),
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
