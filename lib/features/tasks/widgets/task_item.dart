import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/utils/task_actions.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';
import 'package:upfler_mobile/shared/widgets/ui_menu.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class TaskItem extends ConsumerWidget {
  const TaskItem({super.key, required this.task, this.compact = false});

  final Task task;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final status = getDueDateStatus(task.endTime, task.completed, timeZone);

    return UiCard(
      size: compact ? UiCardSize.sm : UiCardSize.md,
      variant: task.completed
          ? UiCardVariant.completed
          : UiCardVariant.standard,
      onTap: () => toggleTaskCompletion(context, ref, task),
      child: Row(
        spacing: UiSpace.s2,
        children: [
          Expanded(
            child: Row(
              spacing: UiSpace.s2_5,
              children: [
                UiCheckbox(
                  value: task.completed,
                  size: UiCheckboxSize.sm,
                  semanticLabel: task.completed
                      ? 'Mark incomplete'
                      : 'Mark complete',
                  onChanged: (_) => toggleTaskCompletion(context, ref, task),
                ),
                Flexible(
                  child: UiText(
                    task.title,
                    size: compact ? UiTextSize.xs : UiTextSize.sm,
                    weight: compact ? UiWeight.semibold : UiWeight.medium,
                    maxLines: 1,
                    decoration: task.completed
                        ? TextDecoration.lineThrough
                        : null,
                    color: task.completed
                        ? ui.textMuted.withValues(alpha: 0.6)
                        : ui.text,
                  ),
                ),
              ],
            ),
          ),
          if (!compact && status != null) _DueBadge(status: status),
          if (!compact)
            UiPublishingBadge(type: task.publishingType, muted: true),
          if (!compact)
            Builder(
              builder: (buttonContext) => Tooltip(
                message: 'Task options',
                child: UiIconButton(
                  icon: FaIcon(
                    FontAwesomeIcons.ellipsisVertical,
                    size: UiIconSize.sm,
                    color: ui.textMuted,
                  ),
                  semanticLabel: 'Task options',
                  variant: UiButtonVariant.ghost,
                  size: UiButtonSize.xs,
                  onPressed: () => showUiMenu(
                    buttonContext,
                    items: [
                      UiMenuItem(
                        label: 'Edit',
                        icon: const FaIcon(FontAwesomeIcons.penToSquare),
                        onSelected: () => showTaskSheet(context, task: task),
                      ),
                      UiMenuItem(
                        label: 'Delete',
                        icon: const FaIcon(FontAwesomeIcons.trash),
                        destructive: true,
                        onSelected: () =>
                            deleteTaskWithToast(context, ref, task),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DueBadge extends StatelessWidget {
  const _DueBadge({required this.status});

  final DueDateStatus status;

  @override
  Widget build(BuildContext context) {
    final variant = status.isCompleted
        ? UiBadgeVariant.neutral
        : status.isOverdue
        ? UiBadgeVariant.danger
        : status.isToday
        ? UiBadgeVariant.accentSubtle
        : UiBadgeVariant.neutral;
    return UiBadge(
      label: status.label,
      variant: variant,
      size: UiBadgeSize.sm,
      icon: const FaIcon(FontAwesomeIcons.calendarDays, size: UiIconSize.xs),
    );
  }
}
