import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/pagination.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';

class TasksRepository {
  TasksRepository(this._dio);
  final Dio _dio;

  Future<List<Task>> fetchMine({
    bool? uncompletedOnly,
    DateTime? startTime,
    DateTime? endTime,
  }) {
    return fetchAllPages(
      _dio,
      Endpoints.tasksMe,
      Task.fromJson,
      query: {
        'uncompleted_only': ?uncompletedOnly,
        'start_time': ?startTime?.toUtc().toIso8601String(),
        'end_time': ?endTime?.toUtc().toIso8601String(),
      },
    );
  }

  Future<TaskStats> fetchStats() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.tasksMeStats);
    return TaskStats.fromJson(res.data!);
  }

  Future<Task> create(TaskCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.tasks,
      data: body.toJson(),
    );
    return Task.fromJson(res.data!);
  }

  Future<Task> update(String taskId, TaskUpdate body) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '${Endpoints.tasks}/${pathSegment(taskId)}',
      data: body.toPatchJson(),
    );
    return Task.fromJson(res.data!);
  }

  Future<void> delete(String taskId) async {
    await _dio.delete<void>('${Endpoints.tasks}/${pathSegment(taskId)}');
  }
}

final tasksRepositoryProvider = Provider<TasksRepository>(
  (ref) => TasksRepository(ref.watch(dioProvider)),
);
