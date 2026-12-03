import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/api_client.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/in_memory_token_storage.dart';

const _baseUrl = 'https://api.test';
const _habits = '/habits/me';
const _refresh = '/auth/refresh-token';

ApiClient _client({
  required TokenStorage storage,
  required FakeResponderAdapter adapter,
  void Function()? onAuthFailure,
  void Function(String access)? onTokensRefreshed,
}) => createApiClient(
  baseUrl: _baseUrl,
  storage: storage,
  onAuthFailure: onAuthFailure ?? () {},
  onTokensRefreshed: onTokensRefreshed,
  adapter: adapter,
);

(int, Object?) _refreshOk(RequestOptions options) => (
  200,
  {'access_token': 'new', 'refresh_token': 'r2', 'token_type': 'bearer'},
);

void main() {
  test('attaches the bearer token to requests', () async {
    final storage = InMemoryTokenStorage(access: 'a1', refresh: 'r1');
    final adapter = FakeResponderAdapter((_) => (200, <String, dynamic>{}));
    final client = _client(storage: storage, adapter: adapter);

    await client.dio.get<dynamic>(_habits);

    expect(adapter.requests.single.headers['Authorization'], 'Bearer a1');
  });

  test('omits the header when no access token is stored', () async {
    final adapter = FakeResponderAdapter((_) => (200, <String, dynamic>{}));
    final client = _client(storage: InMemoryTokenStorage(), adapter: adapter);

    await client.dio.get<dynamic>(_habits);

    expect(
      adapter.requests.single.headers.containsKey('Authorization'),
      isFalse,
    );
  });

  test('401 refreshes tokens and retries the request once', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    final refreshed = <String>[];
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) return _refreshOk(options);
      return options.headers['Authorization'] == 'Bearer new'
          ? (200, {'ok': true})
          : (401, {'detail': 'expired'});
    });
    final client = _client(
      storage: storage,
      adapter: adapter,
      onTokensRefreshed: refreshed.add,
    );

    final res = await client.dio.get<dynamic>(_habits);

    expect(res.statusCode, 200);
    expect(res.data, {'ok': true});
    expect(adapter.countFor(_habits), 2);
    expect(adapter.countFor(_refresh), 1);
    expect(adapter.requests.firstWhere((r) => r.path == _refresh).data, {
      'refresh_token': 'r1',
    });
    expect(await storage.readAccess(), 'new');
    expect(await storage.readRefresh(), 'r2');
    expect(refreshed, ['new']);
  });

  test('a retried request that still returns 401 is rejected', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) return _refreshOk(options);
      return (401, {'detail': 'nope'});
    });
    final client = _client(storage: storage, adapter: adapter);

    await expectLater(
      client.dio.get<dynamic>(_habits),
      throwsA(isA<DioException>().having((e) => statusOf(e), 'status', 401)),
    );
    expect(adapter.countFor(_refresh), 1);
    expect(adapter.countFor(_habits), 2);
  });

  test('two concurrent 401s trigger exactly one refresh', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) {
        await gate.future;
        return _refreshOk(options);
      }
      return options.headers['Authorization'] == 'Bearer new'
          ? (200, {'ok': true})
          : (401, {'detail': 'expired'});
    });
    final client = _client(storage: storage, adapter: adapter);

    final first = client.dio.get<dynamic>(_habits);
    final second = client.dio.get<dynamic>('/habits/logs');
    while (adapter.countFor(_refresh) < 1 || adapter.countFor(_habits) < 1) {
      await Future<void>.delayed(Duration.zero);
    }
    while (adapter.requests.where((r) => r.path != _refresh).length < 2) {
      await Future<void>.delayed(Duration.zero);
    }
    gate.complete();

    final results = await Future.wait([first, second]);

    expect(results.map((r) => r.statusCode), [200, 200]);
    expect(adapter.countFor(_refresh), 1);
  });

  test('refresh 401 clears tokens, notifies and rejects as cancel', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    var failures = 0;
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) return (401, {'detail': 'bad'});
      return (401, {'detail': 'expired'});
    });
    final client = _client(
      storage: storage,
      adapter: adapter,
      onAuthFailure: () => failures++,
    );

    final error = await client.dio
        .get<dynamic>(_habits)
        .then<Object?>((_) => null, onError: (Object e) => e);

    expect(error, isA<DioException>());
    expect(isCancelled(error!), isTrue);
    expect((error as DioException).message, 'Signed out');
    expect(await storage.readAccess(), isNull);
    expect(await storage.readRefresh(), isNull);
    expect(failures, 1);
  });

  test('refresh 5xx propagates the error and keeps tokens', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    var failures = 0;
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) return (500, {'detail': 'x'});
      return (401, {'detail': 'expired'});
    });
    final client = _client(
      storage: storage,
      adapter: adapter,
      onAuthFailure: () => failures++,
    );

    await expectLater(
      client.dio.get<dynamic>(_habits),
      throwsA(
        isA<DioException>()
            .having((e) => e.type, 'type', DioExceptionType.badResponse)
            .having((e) => statusOf(e), 'status', 500),
      ),
    );
    expect(await storage.readAccess(), 'old');
    expect(await storage.readRefresh(), 'r1');
    expect(failures, 0);
  });

  test('refresh 429 keeps tokens and the session', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    var failures = 0;
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) {
        return (429, {'detail': 'Too many requests'});
      }
      return (401, {'detail': 'expired'});
    });
    final client = _client(
      storage: storage,
      adapter: adapter,
      onAuthFailure: () => failures++,
    );

    await expectLater(
      client.dio.get<dynamic>(_habits),
      throwsA(isA<DioException>().having((e) => statusOf(e), 'status', 429)),
    );
    expect(await storage.readRefresh(), 'r1');
    expect(failures, 0);
  });

  test('stores the rotated refresh token after a refresh', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) return _refreshOk(options);
      return options.headers['Authorization'] == 'Bearer new'
          ? (200, <String, dynamic>{})
          : (401, {'detail': 'expired'});
    });
    final client = _client(storage: storage, adapter: adapter);

    await client.dio.get<dynamic>(_habits);

    expect(adapter.requests.firstWhere((r) => r.path == _refresh).data, {
      'refresh_token': 'r1',
    });
    expect(await storage.readRefresh(), 'r2');
  });

  test('401 without a refresh token clears, notifies and cancels', () async {
    final storage = InMemoryTokenStorage(access: 'old');
    var failures = 0;
    final adapter = FakeResponderAdapter((_) => (401, {'detail': 'expired'}));
    final client = _client(
      storage: storage,
      adapter: adapter,
      onAuthFailure: () => failures++,
    );

    final error = await client.dio
        .get<dynamic>(_habits)
        .then<Object?>((_) => null, onError: (Object e) => e);

    expect(isCancelled(error!), isTrue);
    expect(await storage.readAccess(), isNull);
    expect(adapter.countFor(_refresh), 0);
    expect(failures, 1);
  });

  test('auth endpoints are never refreshed', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    var failures = 0;
    final adapter = FakeResponderAdapter(
      (_) => (401, {'detail': 'Invalid credentials'}),
    );
    final client = _client(
      storage: storage,
      adapter: adapter,
      onAuthFailure: () => failures++,
    );

    await expectLater(
      client.dio.post<dynamic>('/auth/login', data: {'email': 'a'}),
      throwsA(isA<DioException>().having((e) => statusOf(e), 'status', 401)),
    );
    expect(adapter.countFor(_refresh), 0);
    expect(adapter.countFor('/auth/login'), 1);
    expect(await storage.readAccess(), 'old');
    expect(failures, 0);
  });

  test('resetAuthState drops an in-flight response as cancel', () async {
    final storage = InMemoryTokenStorage(access: 'a1', refresh: 'r1');
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((_) async {
      await gate.future;
      return (200, {'ok': true});
    });
    final client = _client(storage: storage, adapter: adapter);

    final pending = client.dio.get<dynamic>(_habits);
    while (adapter.countFor(_habits) < 1) {
      await Future<void>.delayed(Duration.zero);
    }
    client.resetAuthState();
    gate.complete();

    final error = await pending.then<Object?>(
      (_) => null,
      onError: (Object e) => e,
    );
    expect(isCancelled(error!), isTrue);
    expect((error as DioException).message, 'Signed out');
  });

  test('resetAuthState fails a waiting refresh and keeps old tokens', () async {
    final storage = InMemoryTokenStorage(access: 'old', refresh: 'r1');
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == _refresh) {
        await gate.future;
        return _refreshOk(options);
      }
      return (401, {'detail': 'expired'});
    });
    final client = _client(storage: storage, adapter: adapter);

    final pending = client.dio.get<dynamic>(_habits);
    while (adapter.countFor(_refresh) < 1) {
      await Future<void>.delayed(Duration.zero);
    }
    client.resetAuthState();

    final error = await pending.then<Object?>(
      (_) => null,
      onError: (Object e) => e,
    );
    gate.complete();
    await Future<void>.delayed(Duration.zero);

    expect(isCancelled(error!), isTrue);
    expect(await storage.readAccess(), 'old');
    expect(await storage.readRefresh(), 'r1');
  });
}
