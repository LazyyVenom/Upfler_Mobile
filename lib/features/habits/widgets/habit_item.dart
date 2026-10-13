import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_target_form.dart';
import 'package:upfler_mobile/features/habits/widgets/publishing_type_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/story_progress_ring.dart';
import 'package:upfler_mobile/features/habits/widgets/streak_text.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

const habitShareOrigin = 'https://upfler.com';

enum _HabitAction { share, edit, delete }

class HabitItem extends ConsumerWidget {
  const HabitItem({super.key, required this.habit});

  final UserHabit habit;

  Future<void> _openMenu(BuildContext context, WidgetRef ref) async {
    final action = await showUiSheet<_HabitAction>(
      context,
      title: habit.name,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MenuRow(
            icon: FontAwesomeIcons.shareNodes,
            label: 'Share Habit',
            onTap: () => Navigator.of(sheetContext).pop(_HabitAction.share),
          ),
          _MenuRow(
            icon: FontAwesomeIcons.penToSquare,
            label: 'Edit Habit',
            onTap: () => Navigator.of(sheetContext).pop(_HabitAction.edit),
          ),
          _MenuRow(
            icon: FontAwesomeIcons.trashCan,
            label: 'Delete Habit',
            destructive: true,
            onTap: () => Navigator.of(sheetContext).pop(_HabitAction.delete),
          ),
        ],
      ),
    );
    if (!context.mounted || action == null) {
      return;
    }
    switch (action) {
      case _HabitAction.share:
        await Clipboard.setData(
          ClipboardData(text: '$habitShareOrigin/h/${habit.templateId}'),
        );
        if (context.mounted) {
          UiToast.of(context).push(text: 'Link Copied!');
        }
      case _HabitAction.edit:
        await _openEdit(context, ref);
      case _HabitAction.delete:
        await _confirmRemove(context, ref);
    }
  }

  Future<void> _openEdit(BuildContext context, WidgetRef ref) {
    return showUiSheet<void>(
      context,
      title: 'Edit: ${habit.name}',
      builder: (sheetContext) => HabitTargetForm(
        initial: HabitTargetValues(
          targetValue: habit.targetValue,
          targetType: habit.targetType,
          publishingType: habit.publishingType ?? PublishingType.private,
        ),
        unitSuffix: unitSuffix(habit.unitAbbreviation),
        submitLabel: 'Save',
        onCancel: () => Navigator.of(sheetContext).pop(),
        onSubmit: (values) async {
          await ref
              .read(myHabitsProvider.notifier)
              .take(
                TakeHabitRequest(
                  templateId: habit.templateId,
                  targetValue: values.targetValue,
                  targetType: values.targetType,
                  publishingType: values.publishingType,
                ),
              );
          if (sheetContext.mounted) {
            Navigator.of(sheetContext).pop();
          }
        },
      ),
    );
  }

  Future<void> _confirmRemove(BuildContext context, WidgetRef ref) async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Remove ${habit.name}?',
      message:
          'Are you sure you want to remove ${habit.name} from your daily habits? Your streak and tracking for this habit will be removed.',
      confirmLabel: 'Remove Habit',
      destructive: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    try {
      await ref.read(myHabitsProvider.notifier).remove(habit.templateId);
    } on Object catch (error) {
      if (context.mounted && !isCancelled(error)) {
        UiToast.of(context)
            .push(text: apiErrorMessage(error, 'Failed to remove habit'));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final percent = habitPercent(habit);
    final isComplete = percent >= 100;
    final unit = habit.unitAbbreviation ?? '';
    final streak = habit.streak;

    return UiCard(
      variant: isComplete ? UiCardVariant.completed : UiCardVariant.standard,
      child: Row(
        spacing: 12,
        children: [
          StoryProgressRing(
            percent: percent.toDouble(),
            size: StoryRingSize.md,
            isComplete: isComplete,
            onTap: () => showHabitLogSheet(context, habit),
            icon: HabitIcon(
              name: habit.name,
              size: 14,
              color: isComplete || percent > 0 ? ui.accent : ui.textMuted,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: UiPressable(
                        onTap: () => context.push('/h/${habit.templateId}'),
                        builder: (context, pressed) => Text(
                          habit.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: uiTextStyle(
                            context,
                            fontSize: 13,
                            lineHeight: 18,
                            color: pressed ? ui.accent : ui.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    if (streak > 0) StreakText(streak: streak),
                    PublishingTypeIcon(publishingType: habit.publishingType),
                  ],
                ),
                Row(
                  spacing: 8,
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
                    if (isComplete)
                      FaIcon(FontAwesomeIcons.check, size: 9, color: ui.accent),
                  ],
                ),
              ],
            ),
          ),
          UiButton(
            label: 'Log',
            variant: UiButtonVariant.secondary,
            size: UiButtonSize.xs,
            onPressed: () => showHabitLogSheet(context, habit),
          ),
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            semanticLabel: 'Habit options',
            leftIcon: FaIcon(
              FontAwesomeIcons.ellipsisVertical,
              size: 13,
              color: ui.textMuted,
            ),
            onPressed: () => _openMenu(context, ref),
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });

  final FaIconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = destructive ? ui.danger : ui.text;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: pressed ? ui.hover : ui.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          spacing: 12,
          children: [
            FaIcon(
              icon,
              size: 13,
              color: destructive ? ui.danger : ui.textMuted,
            ),
            Text(
              label,
              style: uiTextStyle(
                context,
                fontSize: 14,
                lineHeight: 20,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
