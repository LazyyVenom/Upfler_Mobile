import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';

class MyHabitsNotifier extends AsyncNotifier<List<UserHabit>> {
  @override
  Future<List<UserHabit>> build() {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) {
      return Future.value(const []);
    }
    return ref.read(habitsRepositoryProvider).fetchMine();
  }

  Future<void> refresh() async {
    final user = ref.read(currentUsernameProvider);
    final next = await AsyncValue.guard(
      () => ref.read(habitsRepositoryProvider).fetchMine(),
    );
    if (!ref.isCurrentUser(user)) return;
    state = next;
  }

  Future<void> take(TakeHabitRequest request) async {
    final adopted = !(state.value ?? const <UserHabit>[]).any(
      (habit) => habit.templateId == request.templateId,
    );
    await ref.read(habitsRepositoryProvider).take(request);
    if (adopted) {
      ref.track(AnalyticsEvents.habitAdopted, {
        AnalyticsProps.templateId: request.templateId,
      });
    }
    await refresh();
  }

  Future<void> remove(String templateId) async {
    final user = ref.read(currentUsernameProvider);
    await ref.read(habitsRepositoryProvider).remove(templateId);
    if (!ref.isCurrentUser(user)) return;
    final current = state.value;
    if (current != null) {
      state = AsyncData([
        for (final habit in current)
          if (habit.templateId != templateId) habit,
      ]);
    }
  }

  Future<HabitLogResponse> logProgress(
    HabitLogCreate request, {
    HabitLogSource source = HabitLogSource.sheet,
  }) async {
    final user = ref.read(currentUsernameProvider);
    final response = await ref
        .read(habitLogsRepositoryProvider)
        .create(request);
    ref.track(AnalyticsEvents.habitLogged, {
      AnalyticsProps.templateId: request.templateId,
      AnalyticsProps.source: source.name,
    });
    if (!ref.isCurrentUser(user)) return response;
    ref.invalidate(habitLogsForDayProvider);
    await refresh();
    return response;
  }

  Future<void> removeLog(String logId, {required String templateId}) async {
    final user = ref.read(currentUsernameProvider);
    await ref.read(habitLogsRepositoryProvider).remove(logId);
    ref.track(AnalyticsEvents.habitLogUndone, {
      AnalyticsProps.templateId: templateId,
    });
    if (!ref.isCurrentUser(user)) return;
    ref.invalidate(habitLogsForDayProvider);
    await refresh();
  }
}

final myHabitsProvider =
    AsyncNotifierProvider<MyHabitsNotifier, List<UserHabit>>(
      MyHabitsNotifier.new,
    );
