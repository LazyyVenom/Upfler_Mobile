import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/api_client.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/in_memory_token_storage.dart';

ApiClient _client(FakeResponderAdapter adapter) => createApiClient(
  baseUrl: 'https://api.test',
  storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
  adapter: adapter,
  onAuthFailure: () {},
);

FakeResponderAdapter _failingFirst(Object error) {
  var calls = 0;
  return FakeResponderAdapter((options) {
    if (++calls == 1) {
      throw DioException(
        requestOptions: options,
        type: error is DioExceptionType ? error : DioExceptionType.unknown,
        error: error is DioExceptionType ? null : error,
      );
    }
    return (200, {'ok': true});
  });
}

void main() {
  test('a GET is retried once after a connection reset', () async {
    final adapter = _failingFirst(
      const SocketException('Connection reset by peer'),
    );
    final res = await _client(adapter).dio.get<Map<String, dynamic>>('/x');
    expect(res.data, {'ok': true});
    expect(adapter.countFor('/x'), 2);
  });

  test('a GET is retried once after a connect timeout', () async {
    final adapter = _failingFirst(DioExceptionType.connectionTimeout);
    await _client(adapter).dio.get<dynamic>('/x');
    expect(adapter.countFor('/x'), 2);
  });

  test('a GET is not retried more than once', () async {
    final adapter = FakeResponderAdapter(
      (options) => throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
      ),
    );
    await expectLater(
      _client(adapter).dio.get<dynamic>('/x'),
      throwsA(isA<DioException>()),
    );
    expect(adapter.countFor('/x'), 2);
  });

  test('writes and server errors are not retried', () async {
    final adapter = _failingFirst(DioExceptionType.connectionError);
    await expectLater(
      _client(adapter).dio.post<dynamic>('/x'),
      throwsA(isA<DioException>()),
    );
    expect(adapter.countFor('/x'), 1);

    final failing = FakeResponderAdapter((_) => (500, {'detail': 'x'}));
    await expectLater(
      _client(failing).dio.get<dynamic>('/y'),
      throwsA(isA<DioException>()),
    );
    expect(failing.countFor('/y'), 1);
  });
}
