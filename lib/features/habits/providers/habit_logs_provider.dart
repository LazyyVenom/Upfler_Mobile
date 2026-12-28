import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/analytics/providers/habit_stats_provider.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

typedef HabitLogDayQuery = ({String templateId, String date});

final habitLogsForDayProvider = FutureProvider.autoDispose
    .family<List<HabitLogListItem>, HabitLogDayQuery>((ref, query) {
      ref.watch(currentUsernameProvider);
      return ref
          .watch(habitLogsRepositoryProvider)
          .fetch(
            templateId: query.templateId,
            fromDate: query.date,
            toDate: query.date,
          );
    });

const habitLogsWindowDays = 30;

class HabitLogsController extends AsyncNotifier<List<HabitLogListItem>> {
  HabitLogsController(this.templateId);

  final String templateId;

  @override
  Future<List<HabitLogListItem>> build() async {
    final username = ref.watch(currentUsernameProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    if (username == null) {
      return const [];
    }
    final today = todayKey(timeZone, now: ref.watch(clockProvider)());
    return ref
        .read(habitLogsRepositoryProvider)
        .fetch(
          templateId: templateId,
          fromDate: shiftDateKey(today, 1 - habitLogsWindowDays),
          toDate: today,
        );
  }

  Future<void> remove(String logId) async {
    final user = ref.read(currentUsernameProvider);
    await ref.read(habitLogsRepositoryProvider).remove(logId);
    ref.track(AnalyticsEvents.habitLogUndone, {
      AnalyticsProps.templateId: templateId,
    });
    if (!ref.isCurrentUser(user)) return;
    final current = state.value ?? const <HabitLogListItem>[];
    state = AsyncData([
      for (final log in current)
        if (log.id != logId) log,
    ]);
    ref.invalidate(myHabitsProvider);
    ref.invalidate(habitStatsProvider);
  }
}

final habitLogsProvider = AsyncNotifierProvider.autoDispose
    .family<HabitLogsController, List<HabitLogListItem>, String>(
      HabitLogsController.new,
    );
