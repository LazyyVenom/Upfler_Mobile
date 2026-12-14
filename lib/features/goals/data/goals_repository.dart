import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/pagination.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';

class GoalsRepository {
  GoalsRepository(this._dio);
  final Dio _dio;

  Future<List<Goal>> fetchMine() {
    return fetchAllPages(_dio, Endpoints.goalsMe, Goal.fromJson);
  }

  Future<Goal> create(GoalCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.goals,
      data: body.toJson(),
    );
    return Goal.fromJson(res.data!);
  }

  Future<Goal> update(String goalId, GoalUpdate body) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '${Endpoints.goals}/${pathSegment(goalId)}',
      data: body.toPatchJson(),
    );
    return Goal.fromJson(res.data!);
  }

  Future<void> delete(String goalId) async {
    await _dio.delete<void>('${Endpoints.goals}/${pathSegment(goalId)}');
  }
}

final goalsRepositoryProvider = Provider<GoalsRepository>(
  (ref) => GoalsRepository(ref.watch(dioProvider)),
);
