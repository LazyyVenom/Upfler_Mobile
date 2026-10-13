import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';

typedef HabitStatsQuery = ({
  String habitId,
  String? username,
  int year,
  int? month,
});

final habitStatsProvider = FutureProvider.autoDispose
    .family<HabitStats, HabitStatsQuery>((ref, query) {
      final viewer = ref.watch(currentUsernameProvider);
      final repository = ref.watch(habitsRepositoryProvider);
      final owner = query.username;
      if (owner == null || owner == viewer) {
        return repository.fetchStats(
          query.habitId,
          year: query.year,
          month: query.month,
        );
      }
      return repository.fetchPublicStats(
        owner,
        query.habitId,
        year: query.year,
        month: query.month,
      );
    }, retry: (_, _) => null);
