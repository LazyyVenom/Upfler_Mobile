import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/habits/models/habit_overview.dart';
import 'package:upfler_mobile/features/habits/models/habit_stats.dart';
import 'package:upfler_mobile/features/habits/models/habit_unit.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';

class HabitsRepository {
  HabitsRepository(this._dio);

  final Dio _dio;

  Future<List<UserHabit>> fetchMine() async {
    final res = await _dio.get<List<dynamic>>(Endpoints.habitsMe);
    return [
      for (final j in res.data!) UserHabit.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<void> take(TakeHabitRequest request) async {
    await _dio.post<void>(Endpoints.habits, data: request.toJson());
  }

  Future<void> remove(String templateId) async {
    await _dio.delete<void>('${Endpoints.habits}/${pathSegment(templateId)}');
  }

  Future<HabitStats> fetchStats(String habitId, {int? year, int? month}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.habitsMe}/${pathSegment(habitId)}/stats',
      queryParameters: {'year': ?year, 'month': ?month},
    );
    return HabitStats.fromJson(res.data!);
  }

  Future<HabitStats> fetchPublicStats(
    String username,
    String habitId, {
    int? year,
    int? month,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/habits/users/${pathSegment(username)}/${pathSegment(habitId)}/stats/processed',
      queryParameters: {'year': ?year, 'month': ?month},
    );
    return HabitStats.fromJson(res.data!);
  }

  Future<HabitOverview> fetchOverview({int? days}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.habitsOverview,
      queryParameters: {'days': ?days},
    );
    return HabitOverview.fromJson(res.data!);
  }

  Future<List<HabitUnit>> fetchUnits() async {
    final res = await _dio.get<List<dynamic>>(Endpoints.habitsUnits);
    return [
      for (final j in res.data!) HabitUnit.fromJson(j as Map<String, dynamic>),
    ];
  }
}

final habitsRepositoryProvider = Provider<HabitsRepository>(
  (ref) => HabitsRepository(ref.watch(dioProvider)),
);
