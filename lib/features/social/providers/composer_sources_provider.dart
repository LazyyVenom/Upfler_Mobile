import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/goals/data/goals_repository.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/learnings/data/learnings_repository.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/tasks/data/tasks_repository.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

class HabitLogOption {
  const HabitLogOption({required this.log, required this.habit});

  final HabitLogListItem log;
  final UserHabit habit;
}

final composerHabitLogsProvider =
    FutureProvider.autoDispose<List<HabitLogOption>>((ref) async {
      ref.watch(currentUsernameProvider);
      final timeZone = ref.watch(profileTimeZoneProvider);
      final habits = await ref.read(habitsRepositoryProvider).fetchMine();
      final today = todayKey(timeZone);
      final logs = await ref
          .read(habitLogsRepositoryProvider)
          .fetch(fromDate: shiftDateKey(today, -6), toDate: today)
          .catchError((Object _) => const <HabitLogListItem>[]);
      return [
        for (final log in logs)
          for (final habit in habits)
            if (habit.templateId == log.templateId)
              HabitLogOption(log: log, habit: habit),
      ];
    });

final composerGoalsProvider = FutureProvider.autoDispose<List<Goal>>((ref) {
  ref.watch(currentUsernameProvider);
  return ref.read(goalsRepositoryProvider).fetchMine();
});

final composerTasksProvider = FutureProvider.autoDispose<List<Task>>((ref) {
  ref.watch(currentUsernameProvider);
  return ref.read(tasksRepositoryProvider).fetchMine();
});

final composerLearningsProvider = FutureProvider.autoDispose<List<Learning>>((
  ref,
) {
  ref.watch(currentUsernameProvider);
  return ref.read(learningsRepositoryProvider).fetchMine();
});
