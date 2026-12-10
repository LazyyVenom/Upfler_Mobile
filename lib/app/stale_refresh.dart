import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';

enum StaleData { unread, habits, tasks, goals }

const staleDataByTab = <int, Set<StaleData>>{
  0: {StaleData.unread, StaleData.habits},
  1: {StaleData.habits, StaleData.tasks},
  2: {StaleData.habits},
  3: {StaleData.goals},
};

void refreshStaleUserData(
  WidgetRef ref, [
  Set<StaleData> only = const {...StaleData.values},
]) {
  for (final data in only) {
    switch (data) {
      case StaleData.unread:
        if (ref.exists(unreadCountProvider)) {
          unawaited(ref.read(unreadCountProvider.notifier).refreshIfStale());
        }
      case StaleData.habits:
        if (ref.exists(myHabitsProvider)) {
          unawaited(ref.read(myHabitsProvider.notifier).refreshIfStale());
        }
      case StaleData.tasks:
        if (ref.exists(tasksProvider)) {
          unawaited(ref.read(tasksProvider.notifier).refreshIfStale());
        }
      case StaleData.goals:
        if (ref.exists(goalsProvider)) {
          unawaited(ref.read(goalsProvider.notifier).refreshIfStale());
        }
    }
  }
}
