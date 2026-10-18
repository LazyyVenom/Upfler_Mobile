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
    if (attached != null) {
      return Container(
        padding: const EdgeInsets.only(
          left: UiSpace.s3,
          right: UiSpace.s1,
          top: UiSpace.s1,
          bottom: UiSpace.s1,
        ),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: UiRadius.brXl2,
          border: Border.all(color: ui.accent.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: UiSpace.s1_5,
          children: [
            UiPressable(
              onTap: () => _open(context),
              builder: (context, pressed) => ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 200),
                child: UiText(
                  attached.name,
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  maxLines: 1,
                  color: ui.accent,
                ),
              ),
            ),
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
            ),
          ],
        ),
      );
    }
    return UiButton(
      label: 'Attach Habit',
      size: UiButtonSize.sm,
      variant: UiButtonVariant.outline,
      radius: UiRadius.xl2,
      leftIcon: FaIcon(
        FontAwesomeIcons.paperclip,
        size: UiIconSize.sm,
        color: ui.textMuted,
      ),
      onPressed: () => _open(context),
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
