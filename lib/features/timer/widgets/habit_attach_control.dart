import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/time_habit_tile.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_list_row.dart';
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
      return UiListRow(
        title: attached.name,
        leading: FaIcon(
          FontAwesomeIcons.paperclip,
          size: UiIconSize.sm,
          color: ui.accent,
        ),
        trailing: UiButton(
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
        onTap: () => _open(context),
      );
    }
    return UiListRow(
      title: 'Attach Habit',
      leading: FaIcon(
        FontAwesomeIcons.paperclip,
        size: UiIconSize.sm,
        color: ui.textMuted,
      ),
      trailing: FaIcon(
        FontAwesomeIcons.chevronRight,
        size: UiIconSize.xs,
        color: ui.textMuted,
      ),
      onTap: () => _open(context),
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
