import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';

final multiHabitAnalyticsProvider = FutureProvider<MultiHabitAnalyticsData>(
  retry: _noRetry,
  (ref) async {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) return const MultiHabitAnalyticsData.empty();
    final repo = ref.read(habitsRepositoryProvider);
    final overview = await repo.fetchOverview(days: multiHabitOverviewDays);
    final userHabits = await repo.fetchMine().onError(
      (_, _) => const <UserHabit>[],
    );
    return computeMultiHabitAnalytics(overview, userHabits);
  },
);

Duration? _noRetry(int retryCount, Object error) => null;
