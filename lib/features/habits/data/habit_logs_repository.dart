import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';

class HabitLogsRepository {
  HabitLogsRepository(this._dio);

  final Dio _dio;

  Future<HabitLogResponse> create(HabitLogCreate request) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.habitsLogs,
      data: request.toJson(),
    );
    return HabitLogResponse.fromJson(res.data!);
  }

  Future<List<HabitLogListItem>> fetch({
    String? templateId,
    String? fromDate,
    String? toDate,
  }) async {
    final res = await _dio.get<List<dynamic>>(
      Endpoints.habitsLogs,
      queryParameters: {
        'template_id': ?templateId,
        'from_date': ?fromDate,
        'to_date': ?toDate,
      },
    );
    return [
      for (final j in res.data!)
        HabitLogListItem.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<void> remove(String logId) async {
    await _dio.delete<void>('${Endpoints.habitsLogs}/${pathSegment(logId)}');
  }
}

final habitLogsRepositoryProvider = Provider<HabitLogsRepository>(
  (ref) => HabitLogsRepository(ref.watch(dioProvider)),
);
