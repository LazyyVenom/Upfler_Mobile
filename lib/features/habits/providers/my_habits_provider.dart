import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/freshness.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/analytics/providers/habit_stats_provider.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

class MyHabitsNotifier extends AsyncNotifier<List<UserHabit>> {
  DateTime? _fetchedAt;
  Future<void>? _refreshing;

  @override
  Future<List<UserHabit>> build() async {
    final username = ref.watch(currentUsernameProvider);
    _fetchedAt = null;
    _refreshing = null;
    if (username == null) {
      return const [];
    }
    final habits = await ref.read(habitsRepositoryProvider).fetchMine();
    _fetchedAt = _now();
    return habits;
  }

  DateTime _now() => ref.read(clockProvider)();

  Future<void> refreshIfStale() async {
    if (state.isLoading ||
        _refreshing != null ||
        !isStale(_fetchedAt, _now())) {
      return;
    }
    await refresh();
  }

  Future<void> refresh() {
    final pending = _refresh();
    _refreshing = pending;
    return pending.whenComplete(() {
      if (identical(_refreshing, pending)) _refreshing = null;
    });
  }

  Future<void> _refresh() async {
    final user = ref.read(currentUsernameProvider);
    final next = await AsyncValue.guard(
      () => ref.read(habitsRepositoryProvider).fetchMine(),
    );
    if (!ref.isCurrentUser(user)) return;
    if (next.hasValue) _fetchedAt = _now();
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
    ref.invalidate(habitLogsProvider(request.templateId));
    ref.invalidate(habitStatsProvider);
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
    ref.invalidate(habitLogsProvider(templateId));
    ref.invalidate(habitStatsProvider);
    await refresh();
  }
}

final myHabitsProvider =
    AsyncNotifierProvider<MyHabitsNotifier, List<UserHabit>>(
      MyHabitsNotifier.new,
    );
