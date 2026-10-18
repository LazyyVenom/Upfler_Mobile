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
import 'package:upfler_mobile/shared/utils/clock.dart';

const double _narrowRowWidth = 440;

class TaskItem extends ConsumerWidget {
  const TaskItem({super.key, required this.task, this.compact = false});

  final Task task;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final now = ref.watch(clockProvider)();
    final status = getDueDateStatus(
      task.endTime,
      task.completed,
      timeZone,
      now: now,
    );

    UiText titleText({required int maxLines}) => UiText(
      task.title,
      size: compact ? UiTextSize.xs : UiTextSize.sm,
      weight: compact ? UiWeight.semibold : UiWeight.medium,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      decoration: task.completed ? TextDecoration.lineThrough : null,
      color: task.completed ? ui.textMuted.withValues(alpha: 0.6) : ui.text,
    );
    final dueBadge = !compact && status != null
        ? UiBadge(
            label: status.label,
            variant: status.isCompleted
                ? UiBadgeVariant.neutral
                : status.isOverdue
                ? UiBadgeVariant.danger
                : status.isToday
                ? UiBadgeVariant.accentSubtle
                : UiBadgeVariant.neutral,
            size: UiBadgeSize.sm,
            icon: const FaIcon(
              FontAwesomeIcons.calendarDays,
              size: UiIconSize.xs,
            ),
          )
        : null;
    final publishing = !compact
        ? UiPublishingBadge(type: task.publishingType, muted: true)
        : null;
    final options = !compact
        ? Builder(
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
                      onSelected: () => deleteTaskWithToast(context, ref, task),
                    ),
                  ],
                ),
              ),
            ),
          )
        : null;

    return UiCard(
      size: compact ? UiCardSize.sm : UiCardSize.md,
      variant: task.completed
          ? UiCardVariant.completed
          : UiCardVariant.standard,
      onTap: () => toggleTaskCompletion(context, ref, task),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final narrow = constraints.maxWidth < _narrowRowWidth;
          final checkbox = UiCheckbox(
            value: task.completed,
            size: UiCheckboxSize.sm,
            semanticLabel: task.completed ? 'Mark incomplete' : 'Mark complete',
            onChanged: (_) => toggleTaskCompletion(context, ref, task),
          );
          final meta = [?dueBadge, ?publishing];

          if (narrow) {
            return Row(
              spacing: UiSpace.s2,
              children: [
                checkbox,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: UiSpace.s1_5,
                    children: [
                      titleText(maxLines: 2),
                      if (meta.isNotEmpty)
                        Row(spacing: UiSpace.s2, children: meta),
                    ],
                  ),
                ),
                ?options,
              ],
            );
          }

          return Row(
            spacing: UiSpace.s2,
            children: [
              checkbox,
              Expanded(child: titleText(maxLines: 1)),
              ...meta,
              ?options,
            ],
          );
        },
      ),
    );
  }
}
