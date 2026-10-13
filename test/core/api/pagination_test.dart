import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/pagination.dart';

import 'fake_http_adapter.dart';

Map<String, dynamic> _page(int page, int pages) => {
  'items': [
    {'id': 'p$page'},
  ],
  'total': pages,
  'page': page,
  'size': 100,
  'pages': pages,
};

Dio _dio(FakeHttpAdapter adapter) =>
    Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = adapter;

void main() {
  test('fetches pages until the reported page count', () async {
    final adapter = FakeHttpAdapter((options) async {
      final page = options.queryParameters['page'] as int;
      return jsonResponse(200, _page(page, 3));
    });

    final items = await fetchAllPages(
      _dio(adapter),
      '/habits/me',
      (json) => json['id'] as String,
      query: {'kind': 'daily'},
    );

    expect(items, ['p1', 'p2', 'p3']);
    expect(adapter.requests.length, 3);
    expect(adapter.requests[1].queryParameters, {
      'kind': 'daily',
      'page': 2,
      'size': 100,
    });
  });

  test('stops after one request when there is a single page', () async {
    final adapter = FakeHttpAdapter(
      (options) async => jsonResponse(200, _page(1, 1)),
    );

    final items = await fetchAllPages(
      _dio(adapter),
      '/habits/me',
      (json) => json['id'] as String,
    );

    expect(items, ['p1']);
    expect(adapter.requests.length, 1);
  });

  test('never requests more than 50 pages', () async {
    final adapter = FakeHttpAdapter((options) async {
      final page = options.queryParameters['page'] as int;
      return jsonResponse(200, _page(page, 100));
    });

    final items = await fetchAllPages(
      _dio(adapter),
      '/habits/me',
      (json) => json['id'] as String,
    );

    expect(items.length, 50);
    expect(adapter.requests.length, 50);
  });
}
