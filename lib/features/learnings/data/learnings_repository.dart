import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/models/learning_detail.dart';

class LearningsRepository {
  LearningsRepository(this._dio);
  final Dio _dio;

  Future<List<Learning>> list() async {
    final learnings = <Learning>[];
    for (var page = 1; page <= 50; page++) {
      final res = await _dio.get<Map<String, dynamic>>(
        Endpoints.learnings,
        queryParameters: {'page': page, 'size': 100},
      );
      final data = res.data!;
      final items = (data['items'] as List<dynamic>? ?? const [])
          .map((e) => Learning.fromJson(e as Map<String, dynamic>))
          .toList();
      learnings.addAll(items);
      final total = (data['total'] as num?)?.toInt() ?? learnings.length;
      if (items.isEmpty || learnings.length >= total) {
        break;
      }
    }
    return learnings;
  }

  Future<List<String>> categories() async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.learnings}/me/categories',
    );
    return [
      for (final item in res.data?['items'] as List<dynamic>? ?? const [])
        item as String,
    ];
  }

  Future<LearningDetail> detail(String learningId) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.learnings}/${pathSegment(learningId)}',
    );
    return LearningDetail.fromJson(res.data!);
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
      '${Endpoints.learnings}/${pathSegment(learningId)}',
      data: body.toPatchJson(),
    );
    return Learning.fromJson(res.data!);
  }

  Future<void> delete(String learningId) async {
    await _dio.delete<void>(
      '${Endpoints.learnings}/${pathSegment(learningId)}',
    );
  }
}

final learningsRepositoryProvider = Provider<LearningsRepository>(
  (ref) => LearningsRepository(ref.watch(dioProvider)),
);
