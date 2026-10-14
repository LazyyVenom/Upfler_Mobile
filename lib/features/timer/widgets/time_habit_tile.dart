import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class TimeHabitTile extends StatelessWidget {
  const TimeHabitTile({
    super.key,
    required this.habit,
    required this.selected,
    required this.onTap,
    this.selectedLabel = 'Attached',
  });

  final UserHabit habit;
  final bool selected;
  final VoidCallback onTap;
  final String selectedLabel;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final completed = habit.targetValue > 0 && habit.value >= habit.targetValue;
    final unit = habit.unitAbbreviation ?? habit.unitName ?? '';
    return UiCard(
      size: UiCardSize.md,
      variant: selected
          ? UiCardVariant.highlighted
          : completed
          ? UiCardVariant.completed
          : UiCardVariant.standard,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2,
        children: [
          Row(
            children: [
              Expanded(
                child: UiText(
                  habit.name,
                  size: UiTextSize.sm,
                  weight: UiWeight.bold,
                  maxLines: 1,
                  color: selected ? ui.accent : ui.text,
                ),
              ),
              if (selected)
                UiText(
                  selectedLabel,
                  size: UiTextSize.s10,
                  weight: UiWeight.bold,
                  color: ui.accent,
                ),
            ],
          ),
          Row(
            spacing: UiSpace.s2_5,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: habit.value,
                  max: habit.targetValue,
                  size: UiProgressCapsuleSize.xs,
                ),
              ),
              UiText(
                '${formatAmount(habit.value)}/${formatAmount(habit.targetValue)} $unit',
                size: UiTextSize.s11,
                weight: UiWeight.medium,
                color: ui.textMuted,
              ),
              if (completed)
                FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.xs,
                  color: ui.accent,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
