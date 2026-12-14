import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';
import 'package:upfler_mobile/features/timer/models/focus_stats.dart';

final _dateOnly = DateFormat('yyyy-MM-dd');

String? _dateParam(DateTime? date) =>
    date == null ? null : _dateOnly.format(date);

class FocusRepository {
  FocusRepository(this._dio);
  final Dio _dio;

  Future<FocusSessionResponse> createSession(FocusSessionCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.focusSessions,
      data: body.toJson(),
    );
    return FocusSessionResponse.fromJson(res.data!);
  }

  Future<List<FocusSessionResponse>> fetchSessions({
    DateTime? fromDate,
    DateTime? toDate,
    String? templateId,
    int limit = 50,
  }) async {
    final res = await _dio.get<List<dynamic>>(
      Endpoints.focusSessions,
      queryParameters: {
        'from_date': ?_dateParam(fromDate),
        'to_date': ?_dateParam(toDate),
        'template_id': ?templateId,
        'limit': limit,
      },
    );
    return [
      for (final j in res.data!)
        FocusSessionResponse.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<void> deleteSession(String sessionId, {bool revertLog = true}) async {
    await _dio.delete<void>(
      '${Endpoints.focusSessions}/${pathSegment(sessionId)}',
      queryParameters: {'revert_log': revertLog},
    );
  }

  Future<FocusSettings> fetchSettings() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.focusSettings);
    return FocusSettings.fromJson(res.data!);
  }

  Future<FocusSettings> updateSettings(FocusSettings body) async {
    final res = await _dio.put<Map<String, dynamic>>(
      Endpoints.focusSettings,
      data: body.toJson(),
    );
    return FocusSettings.fromJson(res.data!);
  }

  Future<FocusStats> fetchStats({DateTime? fromDate, DateTime? toDate}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.focusStats,
      queryParameters: {
        'from_date': ?_dateParam(fromDate),
        'to_date': ?_dateParam(toDate),
      },
    );
    return FocusStats.fromJson(res.data!);
  }
}

final focusRepositoryProvider = Provider<FocusRepository>(
  (ref) => FocusRepository(ref.watch(dioProvider)),
);
