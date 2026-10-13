import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/reward_toasts.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

Future<void> toggleTaskCompletion(
  BuildContext context,
  WidgetRef ref,
  Task task,
) async {
  final controller = ref.read(tasksProvider.notifier);
  final completed = !task.completed;
  try {
    final rewards = completed
        ? await controller.complete(task.id)
        : await controller.uncomplete(task.id);
    if (context.mounted) {
      showRewardToasts(context, rewards);
    }
  } catch (error) {
    if (!context.mounted || isCancelled(error)) {
      return;
    }
    UiToast.of(context).push(
      text: apiErrorMessage(
        error,
        completed
            ? 'Failed to complete task'
            : 'Failed to mark task uncompleted',
      ),
    );
  }
}

Future<void> deleteTaskWithToast(
  BuildContext context,
  WidgetRef ref,
  Task task,
) async {
  try {
    await ref.read(tasksProvider.notifier).delete(task.id);
  } catch (error) {
    if (!context.mounted || isCancelled(error)) {
      return;
    }
    UiToast.of(context)
        .push(text: apiErrorMessage(error, 'Failed to delete task'));
  }
}
