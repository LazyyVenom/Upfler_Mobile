import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/api_client.dart';
import 'package:upfler_mobile/core/api/prefetch.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/in_memory_token_storage.dart';

ApiClient _client(FakeResponderAdapter adapter) => createApiClient(
  baseUrl: 'https://api.test',
  storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
  adapter: adapter,
  onAuthFailure: () {},
);

void main() {
  test('keys ignore query order and value types', () {
    expect(
      prefetchKeyFor('/social/feed', {'size': 20, 'filter': 'all', 'page': 1}),
      prefetchKeyFor('social/feed', {
        'page': '1',
        'filter': 'all',
        'size': '20',
      }),
    );
    expect(prefetchKeyFor('/habits/me', const {}), '/habits/me');
  });

  test('a primed GET is served once without a second request', () async {
    final adapter = FakeResponderAdapter((_) => (200, {'count': 3}));
    final client = _client(adapter)
      ..prefetch([(path: '/notifications/unread-count', query: const {})]);

    final first = await client.dio.get<Map<String, dynamic>>(
      '/notifications/unread-count',
    );
    expect(first.data, {'count': 3});
    expect(adapter.countFor('/notifications/unread-count'), 1);

    await client.dio.get<Map<String, dynamic>>('/notifications/unread-count');
    expect(adapter.countFor('/notifications/unread-count'), 2);
  });

  test('a consumer arriving mid-flight waits for the primed request', () async {
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((_) async {
      await gate.future;
      return (200, <Object>[]);
    });
    final client = _client(adapter)
      ..prefetch([(path: '/habits/me', query: const {})]);

    final pending = client.dio.get<List<dynamic>>('/habits/me');
    await Future<void>.delayed(Duration.zero);
    gate.complete();

    expect((await pending).data, isEmpty);
    expect(adapter.countFor('/habits/me'), 1);
  });

  test('different queries and other methods are not served', () async {
    final adapter = FakeResponderAdapter((_) => (200, <String, dynamic>{}));
    final client = _client(adapter)
      ..prefetch([
        (path: '/social/feed', query: {'filter': 'all', 'page': 1}),
      ]);
    await Future<void>.delayed(Duration.zero);

    await client.dio.get<dynamic>(
      '/social/feed',
      queryParameters: {'filter': 'following', 'page': 1},
    );
    await client.dio.post<dynamic>('/social/feed');
    expect(adapter.countFor('/social/feed'), 3);
  });

  test('a failed prefetch falls back to a real request', () async {
    var calls = 0;
    final adapter = FakeResponderAdapter(
      (_) => ++calls == 1 ? (500, {'detail': 'x'}) : (200, {'count': 1}),
    );
    final client = _client(adapter)
      ..prefetch([(path: '/notifications/unread-count', query: const {})]);

    final res = await client.dio.get<Map<String, dynamic>>(
      '/notifications/unread-count',
    );
    expect(res.data, {'count': 1});
    expect(calls, 2);
  });

  test('expired and reset entries are not served', () async {
    var now = DateTime(2026);
    final prefetch = ApiPrefetch(now: () => now);
    final adapter = FakeResponderAdapter((_) => (200, <String, dynamic>{}));
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter
      ..interceptors.add(PrefetchInterceptor(prefetch));

    prefetch.prime(dio, [(path: '/a', query: const {})]);
    now = now.add(prefetchLifetime + const Duration(seconds: 1));
    await dio.get<dynamic>('/a');
    expect(adapter.countFor('/a'), 2);

    prefetch.prime(dio, [(path: '/b', query: const {})]);
    prefetch.clear();
    await dio.get<dynamic>('/b');
    expect(adapter.countFor('/b'), 2);
  });

  test('priming again replaces an expired entry', () async {
    var now = DateTime(2026);
    var version = 0;
    final prefetch = ApiPrefetch(now: () => now);
    final adapter = FakeResponderAdapter((_) => (200, {'v': ++version}));
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter
      ..interceptors.add(PrefetchInterceptor(prefetch));

    prefetch.prime(dio, [(path: '/a', query: const {})]);
    now = now.add(prefetchLifetime + const Duration(seconds: 1));
    prefetch.prime(dio, [(path: '/a', query: const {})]);
    final res = await dio.get<Map<String, dynamic>>('/a');
    expect(res.data, {'v': 2});
    expect(adapter.countFor('/a'), 2);
  });
}
