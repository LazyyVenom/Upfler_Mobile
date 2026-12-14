import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';

class InterestsRepository {
  InterestsRepository(this._dio);

  final Dio _dio;

  Future<Page<Category>> fetchCategories({int page = 1, int size = 100}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.categories,
      queryParameters: {'page': page, 'size': size},
    );
    return Page.fromJson(res.data!, Category.fromJson);
  }

  Future<Page<Category>> fetchMyInterests({
    int page = 1,
    int size = 100,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.userInterestsMe,
      queryParameters: {'page': page, 'size': size},
    );
    return Page.fromJson(res.data!, Category.fromJson);
  }

  Future<void> addInterest(String categoryId) async {
    await _dio.post<void>(
      '${Endpoints.userInterests}/${pathSegment(categoryId)}',
    );
  }

  Future<void> removeInterest(String categoryId) async {
    await _dio.delete<void>(
      '${Endpoints.userInterests}/${pathSegment(categoryId)}',
    );
  }
}

final interestsRepositoryProvider = Provider<InterestsRepository>(
  (ref) => InterestsRepository(ref.watch(dioProvider)),
);
