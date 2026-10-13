import 'package:dio/dio.dart';
import 'package:upfler_mobile/core/api/page.dart';

const _pageSize = 100;

Future<List<T>> fetchAllPages<T>(
  Dio dio,
  String path,
  T Function(Map<String, dynamic>) fromJson, {
  Map<String, dynamic> query = const {},
}) async {
  final items = <T>[];
  var page = 1;
  while (true) {
    final res = await dio.get<Map<String, dynamic>>(
      path,
      queryParameters: {...query, 'page': page, 'size': _pageSize},
    );
    final current = Page.fromJson(res.data!, fromJson);
    items.addAll(current.items);
    if (page >= current.pages) return items;
    page++;
  }
}
