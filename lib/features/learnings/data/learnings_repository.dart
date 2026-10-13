import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';

class LearningsRepository {
  LearningsRepository(this._dio);
  final Dio _dio;

  Future<List<Learning>> fetchMine() async {
    final items = <Learning>[];
    var page = 1;
    while (true) {
      final res = await _dio.get<Map<String, dynamic>>(
        Endpoints.learnings,
        queryParameters: {'page': page, 'size': 100},
      );
      final data = res.data!;
      final batch = [
        for (final j in data['items'] as List<dynamic>)
          Learning.fromJson(j as Map<String, dynamic>),
      ];
      items.addAll(batch);
      if (batch.isEmpty || items.length >= (data['total'] as int)) return items;
      page++;
    }
  }

  Future<Learning> create(LearningCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.learnings,
      data: body.toJson(),
    );
    return Learning.fromJson(res.data!);
  }

  Future<Learning> update(String learningId, LearningUpdate body) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '${Endpoints.learnings}/$learningId',
      data: body.toPatchJson(),
    );
    return Learning.fromJson(res.data!);
  }

  Future<void> delete(String learningId) async {
    await _dio.delete<void>('${Endpoints.learnings}/$learningId');
  }
}

final learningsRepositoryProvider = Provider<LearningsRepository>(
  (ref) => LearningsRepository(ref.watch(dioProvider)),
);
