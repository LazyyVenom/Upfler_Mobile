import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/utils/task_actions.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class TaskList extends ConsumerWidget {
  const TaskList({super.key, required this.tasks});

  final List<Task> tasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    return Column(
      spacing: UiSpace.s1_5,
      children: [
        for (final task in tasks)
          UiCard(
            size: UiCardSize.sm,
            variant: task.completed
                ? UiCardVariant.completed
                : UiCardVariant.standard,
            onTap: () => toggleTaskCompletion(context, ref, task),
            child: Row(
              spacing: UiSpace.s2_5,
              children: [
                UiCheckbox(
                  value: task.completed,
                  semanticLabel: task.completed
                      ? 'Mark incomplete'
                      : 'Mark complete',
                  onChanged: (_) => toggleTaskCompletion(context, ref, task),
                ),
                Expanded(
                  child: UiText(
                    task.title,
                    size: UiTextSize.xs,
                    weight: UiWeight.semibold,
                    maxLines: 1,
                    decoration: task.completed
                        ? TextDecoration.lineThrough
                        : null,
                    color: task.completed ? ui.textFaded : ui.text,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
