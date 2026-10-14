import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
        spacing: 8,
        children: [
          Row(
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
                    color: selected ? ui.accent : ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (selected)
                Text(
                  selectedLabel,
                  style: uiTextStyle(
                    context,
                    fontSize: 10,
                    lineHeight: 14,
                    color: ui.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: habit.value,
                  max: habit.targetValue,
                  size: UiProgressCapsuleSize.xs,
                ),
              ),
              Text(
                '${formatAmount(habit.value)}/${formatAmount(habit.targetValue)} $unit',
                style: uiTextStyle(
                  context,
                  fontSize: 11,
                  lineHeight: 14,
                  color: ui.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (completed)
                FaIcon(FontAwesomeIcons.check, size: 8, color: ui.accent),
            ],
          ),
        ],
      ),
    );
  }
}
