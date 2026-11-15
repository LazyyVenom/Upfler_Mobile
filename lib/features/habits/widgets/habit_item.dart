import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_target_form.dart';
import 'package:upfler_mobile/features/habits/widgets/story_progress_ring.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_copy_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_menu.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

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
          UiCopyAction(
            text: '${Env.shareOrigin}/h/${habit.templateId}',
            errorText: 'Could not copy link',
            onCopied: () => Future<void>.delayed(uiCopiedDuration, () {
              if (sheetContext.mounted &&
                  ModalRoute.of(sheetContext)?.isCurrent == true) {
                Navigator.of(sheetContext).pop();
              }
            }),
            builder: (context, copied, copy) => UiMenuRow(
              icon: FaIcon(
                copied ? FontAwesomeIcons.check : FontAwesomeIcons.shareNodes,
                color: copied ? context.ui.success : null,
              ),
              label: 'Share Habit',
              onTap: copied ? null : copy,
            ),
          ),
          UiMenuRow(
            icon: const FaIcon(FontAwesomeIcons.penToSquare),
            label: 'Edit Habit',
            onTap: () => Navigator.of(sheetContext).pop(_HabitAction.edit),
          ),
          UiMenuRow(
            icon: const FaIcon(FontAwesomeIcons.trashCan),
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
        return;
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
        spacing: UiSpace.s3,
        children: [
          StoryProgressRing(
            percent: percent.toDouble(),
            size: StoryRingSize.md,
            isComplete: isComplete,
            onTap: () =>
                showHabitLogSheet(context, habit, source: HabitLogSource.row),
            icon: HabitIcon(
              name: habit.name,
              size: UiIconSize.md,
              color: isComplete || percent > 0 ? ui.accent : ui.textMuted,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s1_5,
              children: [
                Row(
                  spacing: UiSpace.s2,
                  children: [
                    Expanded(
                      child: Semantics(
                        button: true,
                        label: habit.name,
                        child: UiPressable(
                          onTap: () => context.push(
                            tabPath(context, 'habits/${habit.templateId}'),
                          ),
                          builder: (context, pressed) => UiText(
                            habit.name,
                            size: UiTextSize.sm,
                            weight: UiWeight.semibold,
                            color: pressed ? ui.accent : ui.text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                    if (streak > 0)
                      UiStreakBadge(
                        streak: streak,
                        size: UiStreakBadgeSize.xs,
                        period: streakPeriodFor(habit.targetType),
                      ),
                    UiPublishingBadge(type: habit.publishingType),
                  ],
                ),
                Row(
                  spacing: UiSpace.s2,
                  children: [
                    Expanded(
                      child: UiProgressCapsule(
                        value: habit.value,
                        max: habit.targetValue,
                      ),
                    ),
                    UiText(
                      '${formatAmount(habit.value)}/${formatAmount(habit.targetValue)} $unit'
                          .trim(),
                      size: UiTextSize.s11,
                      weight: UiWeight.medium,
                      color: ui.textMuted,
                    ),
                    if (isComplete)
                      FaIcon(
                        FontAwesomeIcons.check,
                        size: UiIconSize.xs,
                        color: ui.accent,
                      ),
                  ],
                ),
              ],
            ),
          ),
          UiButton(
            label: 'Log',
            variant: UiButtonVariant.secondary,
            size: UiButtonSize.xs,
            onPressed: () =>
                showHabitLogSheet(context, habit, source: HabitLogSource.row),
          ),
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            semanticLabel: 'Habit options',
            leftIcon: FaIcon(
              FontAwesomeIcons.ellipsisVertical,
              size: UiIconSize.md,
              color: ui.textMuted,
            ),
            onPressed: () => _openMenu(context, ref),
          ),
        ],
      ),
    );
  }
}
