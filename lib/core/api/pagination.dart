import 'package:dio/dio.dart';
import 'package:upfler_mobile/core/api/page.dart';

const _pageSize = 100;
const _maxPages = 50;

Future<List<T>> fetchAllPages<T>(
  Dio dio,
  String path,
  T Function(Map<String, dynamic>) fromJson, {
  Map<String, dynamic> query = const {},
}) async {
  final items = <T>[];
  for (var page = 1; page <= _maxPages; page++) {
    final res = await dio.get<Map<String, dynamic>>(
      path,
      queryParameters: {...query, 'page': page, 'size': _pageSize},
    );
    final result = Page.fromJson(res.data!, fromJson);
    items.addAll(result.items);
    if (page >= result.pages) {
      break;
    }
  }
  return items;
}
