import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/time_habit_tile.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitAttachControl extends StatelessWidget {
  const HabitAttachControl({
    super.key,
    required this.habits,
    required this.selectedHabitId,
    required this.onSelect,
  });

  final List<UserHabit> habits;
  final String? selectedHabitId;
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final attached = habits
        .where((habit) => habit.templateId == selectedHabitId)
        .firstOrNull;
    final hasHabit = attached != null;
    return UiPressable(
      onTap: () => _open(context),
      builder: (context, pressed) => Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
        decoration: BoxDecoration(
          color: pressed ? ui.hover : ui.surface,
          borderRadius: UiRadius.brXl,
          border: Border.all(color: ui.border, width: UiBorder.width),
        ),
        child: Row(
          spacing: UiSpace.s3,
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: (hasHabit ? ui.accent : ui.textMuted).withValues(
                  alpha: 0.12,
                ),
                borderRadius: UiRadius.brLg,
              ),
              child: FaIcon(
                FontAwesomeIcons.paperclip,
                size: UiIconSize.sm,
                color: hasHabit ? ui.accent : ui.textMuted,
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UiText(
                    hasHabit ? attached.name : 'Attach Habit',
                    size: UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: ui.text,
                    maxLines: 1,
                  ),
                  if (hasHabit)
                    UiText(
                      'Attached habit',
                      size: UiTextSize.s11,
                      color: ui.textMuted,
                      maxLines: 1,
                    ),
                ],
              ),
            ),
            if (hasHabit)
              UiButton(
                iconOnly: true,
                size: UiButtonSize.xs,
                variant: UiButtonVariant.ghost,
                leftIcon: FaIcon(
                  FontAwesomeIcons.xmark,
                  size: UiIconSize.xs,
                  color: ui.textMuted,
                ),
                semanticLabel: 'Detach habit',
                onPressed: () => onSelect(null),
              )
            else
              FaIcon(
                FontAwesomeIcons.chevronRight,
                size: 11,
                color: ui.textFaded,
              ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context) {
    showUiSheet<void>(
      context,
      title: 'Attach Time-Based Habit',
      builder: (sheetContext) {
        final timeHabits = habits.where(isTimeBasedHabit).toList();
        return _HabitPickerBody(
          habits: timeHabits,
          selectedHabitId: selectedHabitId,
          onSelect: (id) {
            onSelect(id);
            Navigator.of(sheetContext).pop();
          },
        );
      },
    );
  }
}

class _HabitPickerBody extends StatelessWidget {
  const _HabitPickerBody({
    required this.habits,
    required this.selectedHabitId,
    required this.onSelect,
  });

  final List<UserHabit> habits;
  final String? selectedHabitId;
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        UiText(
          '${habits.length} available',
          size: UiTextSize.s11,
          weight: UiWeight.semibold,
          color: ui.textMuted,
        ),
        if (habits.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: UiSpace.s4),
            child: UiText(
              'No time-based habits found.',
              size: UiTextSize.xs,
              weight: UiWeight.medium,
              color: ui.textMuted,
              align: TextAlign.center,
            ),
          )
        else
          for (final habit in habits)
            TimeHabitTile(
              habit: habit,
              selected: habit.templateId == selectedHabitId,
              onTap: () => onSelect(
                habit.templateId == selectedHabitId ? null : habit.templateId,
              ),
            ),
        if (selectedHabitId != null)
          UiButton(
            label: 'Detach Habit',
            variant: UiButtonVariant.danger,
            size: UiButtonSize.sm,
            fullWidth: true,
            onPressed: () => onSelect(null),
          ),
      ],
    );
  }
}
