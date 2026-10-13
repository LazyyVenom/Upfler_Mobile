import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';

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
