import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/api_client.dart';

import '../../support/fake_analytics.dart';
import '../../support/fake_responder_adapter.dart';
import '../../support/in_memory_token_storage.dart';

const _postPath = '/posts/0b6f1c2e-3d4a-4b5c-8d9e-0f1a2b3c4d5e/comments';

(FakeAnalytics, ApiClient) _client(int status) {
  final analytics = FakeAnalytics();
  final client = createApiClient(
    baseUrl: 'https://api.test',
    storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
    onAuthFailure: () {},
    adapter: FakeResponderAdapter(
      (options) => options.path == '/auth/refresh-token'
          ? (401, <String, dynamic>{})
          : (status, <String, dynamic>{'detail': 'x'}),
    ),
    analytics: analytics,
  );
  return (analytics, client);
}

void main() {
  test('reports 5xx failures with method, path template and status', () async {
    final (analytics, client) = _client(503);

    await expectLater(
      client.dio.post<dynamic>(_postPath),
      throwsA(isA<DioException>()),
    );

    expect(analytics.errors, hasLength(1));
    expect(analytics.errors.single.error, isA<DioException>());
    expect(analytics.errors.single.context, {
      'http_method': 'POST',
      'path': '/posts/:id/comments',
      'status': 503,
    });
  });

  for (final status in [400, 401, 403, 404, 422]) {
    test('does not report $status responses', () async {
      final (analytics, client) = _client(status);

      await expectLater(
        client.dio.get<dynamic>(_postPath),
        throwsA(isA<DioException>()),
      );

      expect(analytics.errors, isEmpty);
    });
  }

  test('does not report cancelled requests', () async {
    final (analytics, client) = _client(500);
    final token = CancelToken()..cancel();

    await expectLater(
      client.dio.get<dynamic>(_postPath, cancelToken: token),
      throwsA(isA<DioException>()),
    );

    expect(analytics.errors, isEmpty);
  });
}
