import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/utils/task_actions.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';

enum _TaskMenuAction { edit, delete }

class TaskItem extends ConsumerWidget {
  const TaskItem({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final status = getDueDateStatus(task.endTime, task.completed, timeZone);

    return UiCard(
      variant: task.completed
          ? UiCardVariant.completed
          : UiCardVariant.standard,
      onTap: () => toggleTaskCompletion(context, ref, task),
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: Row(
              spacing: 12,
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
                  child: Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      decoration: task.completed
                          ? TextDecoration.lineThrough
                          : null,
                      color: task.completed
                          ? ui.textMuted.withValues(alpha: 0.6)
                          : ui.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (status != null) _DueChip(status: status),
          _VisibilityIcon(type: task.publishingType),
          PopupMenuButton<_TaskMenuAction>(
            tooltip: 'Task options',
            color: ui.surface,
            icon: FaIcon(
              FontAwesomeIcons.ellipsisVertical,
              size: 13,
              color: ui.textMuted,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: ui.border),
            ),
            onSelected: (action) => switch (action) {
              _TaskMenuAction.edit => showTaskSheet(context, task: task),
              _TaskMenuAction.delete => deleteTaskWithToast(context, ref, task),
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: _TaskMenuAction.edit,
                child: _MenuRow(
                  icon: FontAwesomeIcons.penToSquare,
                  label: 'Edit',
                  color: ui.text,
                  iconColor: ui.textMuted,
                ),
              ),
              PopupMenuItem(
                value: _TaskMenuAction.delete,
                child: _MenuRow(
                  icon: FontAwesomeIcons.trash,
                  label: 'Delete',
                  color: ui.danger,
                  iconColor: ui.danger,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DueChip extends StatelessWidget {
  const _DueChip({required this.status});

  final DueDateStatus status;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final Color foreground;
    final Color? background;
    final Color border;
    var weight = FontWeight.w500;
    if (status.isCompleted) {
      foreground = ui.textMuted.withValues(alpha: 0.6);
      background = null;
      border = ui.surface.withValues(alpha: 0);
    } else if (status.isOverdue) {
      foreground = ui.danger;
      background = ui.danger.withValues(alpha: 0.1);
      border = ui.danger.withValues(alpha: 0.25);
      weight = FontWeight.w600;
    } else if (status.isToday) {
      foreground = ui.accent;
      background = ui.accent.withValues(alpha: 0.1);
      border = ui.accent.withValues(alpha: 0.25);
      weight = FontWeight.w600;
    } else {
      foreground = ui.textMuted;
      background = ui.surface;
      border = ui.border;
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            FaIcon(FontAwesomeIcons.calendarDays, size: 10, color: foreground),
            Text(
              status.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: weight,
                color: foreground,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisibilityIcon extends StatelessWidget {
  const _VisibilityIcon({required this.type});

  final PublishingType type;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final icon = switch (type) {
      PublishingType.public => FontAwesomeIcons.earthAmericas,
      PublishingType.friends => FontAwesomeIcons.userGroup,
      PublishingType.private => FontAwesomeIcons.lock,
    };
    return Padding(
      padding: const EdgeInsets.all(4),
      child: FaIcon(icon, size: 11, color: ui.textMuted),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.color,
    required this.iconColor,
  });

  final FaIconData icon;
  final String label;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        FaIcon(icon, size: 11, color: iconColor),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}
