import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/time_habit_tile.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
        padding: const EdgeInsets.only(left: 12, right: 4, top: 4, bottom: 4),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: ui.accent.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            UiPressable(
              onTap: () => _open(context),
              builder: (context, pressed) => ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 200),
                child: Text(
                  attached.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            UiButton(
              iconOnly: true,
              size: UiButtonSize.xs,
              variant: UiButtonVariant.ghost,
              leftIcon: FaIcon(
                FontAwesomeIcons.xmark,
                size: 10,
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
      leftIcon: FaIcon(
        FontAwesomeIcons.paperclip,
        size: 11,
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
      spacing: 8,
      children: [
        Text(
          '${habits.length} available',
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: ui.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (habits.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'No time-based habits found.',
              textAlign: TextAlign.center,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
                fontWeight: FontWeight.w500,
              ),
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
