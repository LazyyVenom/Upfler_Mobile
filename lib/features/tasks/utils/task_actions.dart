import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_announcer.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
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
      announceRewardsAndSyncXp(context, ref, rewards);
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

const taskDeleteUndoWindow = Duration(seconds: 4);

class PendingTaskDeletes extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  void add(String id) => state = {...state, id};

  void remove(String id) => state = {...state}..remove(id);
}

final pendingTaskDeletesProvider =
    NotifierProvider<PendingTaskDeletes, Set<String>>(PendingTaskDeletes.new);

void deleteTaskWithToast(BuildContext context, WidgetRef ref, Task task) {
  final container = ProviderScope.containerOf(context);
  final toast = UiToast.of(context);
  final pending = container.read(pendingTaskDeletesProvider.notifier);
  if (container.read(pendingTaskDeletesProvider).contains(task.id)) return;
  pending.add(task.id);
  Timer? timer;
  var undone = false;
  Future<void> commit() async {
    try {
      await container.read(tasksProvider.notifier).delete(task.id);
    } catch (error) {
      if (!isCancelled(error)) {
        toast.push(text: apiErrorMessage(error, 'Failed to delete task'));
      }
    } finally {
      pending.remove(task.id);
    }
  }

  timer = Timer(taskDeleteUndoWindow, () {
    if (!undone) commit();
  });
  toast.push(
    text: 'Task deleted',
    actionLabel: 'Undo',
    duration: taskDeleteUndoWindow,
    onAction: () {
      undone = true;
      timer?.cancel();
      pending.remove(task.id);
    },
  );
}
