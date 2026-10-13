import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/utils/task_actions.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';

class TaskList extends ConsumerWidget {
  const TaskList({super.key, required this.tasks});

  final List<Task> tasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    return Column(
      spacing: 6,
      children: [
        for (final task in tasks)
          UiCard(
            size: UiCardSize.sm,
            variant: task.completed
                ? UiCardVariant.completed
                : UiCardVariant.standard,
            onTap: () => toggleTaskCompletion(context, ref, task),
            child: Row(
              spacing: 10,
              children: [
                UiCheckbox(
                  value: task.completed,
                  semanticLabel: task.completed
                      ? 'Mark incomplete'
                      : 'Mark complete',
                  onChanged: (_) => toggleTaskCompletion(context, ref, task),
                ),
                Expanded(
                  child: Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      decoration: task.completed
                          ? TextDecoration.lineThrough
                          : null,
                      color: task.completed ? ui.textFaded : ui.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
