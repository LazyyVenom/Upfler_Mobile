import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/session/session_user_cache.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/core/watch/watch_link.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';

import '../../support/fake_analytics.dart';
import '../../support/fake_responder_adapter.dart';
import '../../support/fake_watch_bridge.dart';
import '../../support/in_memory_token_storage.dart';
import '../../support/in_memory_watch_token_store.dart';
import '../../support/test_app.dart';

const _me = {
  'email': 'demo@upfler.test',
  'username': 'demo',
  'first_name': 'Demo',
  'xp_points': 120,
  'timezone': 'Asia/Kolkata',
};

const _token = {
  'access_token': 'new-access',
  'refresh_token': 'new-refresh',
  'token_type': 'bearer',
};

Future<ProviderContainer> _container(
  FakeResponderAdapter adapter,
  TokenStorage storage, [
  WatchBridge? watchBridge,
  AuthSheet? authSheet,
  Analytics? analytics,
  WatchTokenStore? watchTokens,
]) async {
  final container = ProviderContainer(
    overrides: [
      ...await testOverrides(
        adapter: adapter,
        storage: storage,
        watchBridge: watchBridge,
        watchTokens: watchTokens,
      ),
      if (authSheet != null) authSheetProvider.overrideWithValue(authSheet),
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

String _jwt(String userId) {
  String part(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.${part({'sub': userId})}.sig';
}

class _OrderedAnalytics extends FakeAnalytics {
  final calls = <String>[];

  @override
  void capture(String event, [Map<String, Object> properties = const {}]) {
    calls.add('capture:$event');
    super.capture(event, properties);
  }

  @override
  void identify(String userId, {Map<String, Object> properties = const {}}) {
    calls.add('identify');
    super.identify(userId, properties: properties);
  }

  @override
  void reset() {
    calls.add('reset');
    super.reset();
  }
}

Future<void> _drain() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

Future<SessionState> _settled(ProviderContainer container) async {
  container.read(sessionProvider);
  for (var i = 0; i < 50; i++) {
    await Future<void>.delayed(Duration.zero);
    final state = container.read(sessionProvider);
    if (state.status != SessionStatus.restoring) {
      return state;
    }
  }
  return container.read(sessionProvider);
}

void main() {
  test('restores a signed in session from stored tokens', () async {
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a', refresh: 'r'),
    );
    final state = await _settled(container);
    expect(state.status, SessionStatus.signedIn);
    expect(state.user?.username, 'demo');
    expect(container.read(currentUsernameProvider), 'demo');
    expect(container.read(profileTimeZoneProvider), 'Asia/Kolkata');
  });

  test('is signed out without stored tokens', () async {
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(adapter, InMemoryTokenStorage());
    final state = await _settled(container);
    expect(state.status, SessionStatus.signedOut);
    expect(adapter.requests, isEmpty);
  });

  test(
    'Google login exchanges the code, stores tokens and loads the user',
    () async {
      final storage = InMemoryTokenStorage();
      final adapter = FakeResponderAdapter(
        (options) => options.path == '/auth/google/exchange'
            ? (200, _token)
            : (200, _me),
      );
      final container = await _container(
        adapter,
        storage,
        null,
        (url, scheme) async => 'upfler://auth?code=one-time',
      );
      await _settled(container);
      await container.read(sessionProvider.notifier).loginWithGoogle();
      expect(container.read(sessionProvider).user?.username, 'demo');
      expect(await storage.readAccess(), 'new-access');
      expect(adapter.requests.first.path, '/auth/google/exchange');
      final body = adapter.requests.first.data! as Map;
      expect(body['code'], 'one-time');
      expect(body['code_verifier'], hasLength(64));
    },
  );

  test('a cancelled Google sheet leaves the user signed out', () async {
    final storage = InMemoryTokenStorage();
    final adapter = FakeResponderAdapter((options) => (200, _token));
    final container = await _container(
      adapter,
      storage,
      null,
      (url, scheme) async => throw PlatformException(code: 'CANCELED'),
    );
    await _settled(container);
    await container.read(sessionProvider.notifier).loginWithGoogle();
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
    expect(adapter.requests, isEmpty);
    expect(await storage.readAccess(), isNull);
  });

  test('logout revokes the refresh token and the watch session', () async {
    final storage = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final watchTokens = InMemoryWatchTokenStore('watch-r');
    final bridge = RecordingWatchBridge();
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/logout' ? (204, null) : (200, _me),
    );
    final container = await _container(
      adapter,
      storage,
      bridge,
      null,
      null,
      watchTokens,
    );
    await _settled(container);
    await container.read(sessionProvider.notifier).logout();
    await _drain();
    final logouts = adapter.requests
        .where((r) => r.path == '/auth/logout')
        .map((r) => r.data)
        .toList();
    expect(logouts, [
      {'refresh_token': 'r'},
      {'refresh_token': 'watch-r'},
    ]);
    expect(watchTokens.value, isNull);
    expect(bridge.clears, 1);
    expect(await storage.readRefresh(), isNull);
  });

  test('logout signs out even when the server is unreachable', () async {
    final storage = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/logout' ? (503, null) : (200, _me),
    );
    final container = await _container(adapter, storage);
    await _settled(container);
    await container.read(sessionProvider.notifier).logout();
    await _drain();
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
    expect(await storage.readAccess(), isNull);
  });

  test('sign in mints a watch session when a watch is paired', () async {
    final bridge = RecordingWatchBridge()..available = true;
    final watchTokens = InMemoryWatchTokenStore('old-watch-r');
    final adapter = FakeResponderAdapter((options) {
      return switch (options.path) {
        '/auth/google/exchange' => (200, _token),
        '/auth/device-token' => (
          200,
          {'access_token': 'watch-a', 'refresh_token': 'watch-r'},
        ),
        '/auth/logout' => (204, null),
        _ => (200, _me),
      };
    });
    final container = await _container(
      adapter,
      InMemoryTokenStorage(),
      bridge,
      (url, scheme) async => 'upfler://auth?code=one-time',
      null,
      watchTokens,
    );
    await _settled(container);
    await container.read(sessionProvider.notifier).loginWithGoogle();
    await _drain();
    final deviceToken = adapter.requests.singleWhere(
      (r) => r.path == '/auth/device-token',
    );
    expect(deviceToken.data, {'client': 'watch'});
    expect(deviceToken.headers['Authorization'], 'Bearer new-access');
    expect(bridge.sessions.single, (
      access: 'watch-a',
      refresh: 'watch-r',
      baseUrl: Env.apiBaseUrl,
    ));
    expect(watchTokens.value, 'watch-r');
    expect(adapter.requests.singleWhere((r) => r.path == '/auth/logout').data, {
      'refresh_token': 'old-watch-r',
    });
  });

  test('restore links the watch without sharing the phone tokens', () async {
    final bridge = RecordingWatchBridge()..available = true;
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/device-token'
          ? (200, {'access_token': 'watch-a', 'refresh_token': 'watch-r'})
          : (200, _me),
    );
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a', refresh: 'r'),
      bridge,
    );
    await _settled(container);
    await _drain();
    expect(bridge.sessions.single.refresh, 'watch-r');
    expect(bridge.sessions.single.access, 'watch-a');
  });

  test('no watch session is minted without a paired watch', () async {
    final bridge = RecordingWatchBridge();
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a', refresh: 'r'),
      bridge,
    );
    await _settled(container);
    await _drain();
    expect(bridge.sessions, isEmpty);
    expect(adapter.countFor('/auth/device-token'), 0);
  });

  test('a failed auth refresh clears the watch session', () async {
    final bridge = RecordingWatchBridge();
    final watchTokens = InMemoryWatchTokenStore('watch-r');
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a', refresh: 'r'),
      bridge,
      null,
      null,
      watchTokens,
    );
    await _settled(container);
    container.read(sessionProvider.notifier).handleAuthFailure();
    await _drain();
    expect(bridge.clears, 1);
    expect(watchTokens.value, isNull);
  });

  test('logout clears tokens and signs out', () async {
    final storage = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(adapter, storage);
    await _settled(container);
    await container.read(sessionProvider.notifier).logout();
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
    expect(await storage.readAccess(), isNull);
    expect(container.read(currentUsernameProvider), isNull);
  });

  test('a rejected refresh signs the user out', () async {
    final storage = InMemoryTokenStorage(access: 'a', refresh: 'r');
    var meCalls = 0;
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/auth/refresh-token') {
        return (401, {'detail': 'Invalid refresh token'});
      }
      meCalls++;
      return meCalls == 1 ? (200, _me) : (401, {'detail': 'expired'});
    });
    final container = await _container(adapter, storage);
    await _settled(container);
    await container.read(sessionProvider.notifier).refreshUser();
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
    expect(await storage.readRefresh(), isNull);
  });

  test('a rejected restore clears the previous account focus state', () async {
    final storage = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final adapter = FakeResponderAdapter(
      (options) => (401, {'detail': 'expired'}),
    );
    final container = ProviderContainer(
      overrides: await testOverrides(adapter: adapter, storage: storage),
    );
    addTearDown(container.dispose);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('upfler-focus-timer', '{}');
    await prefs.setString('upfler-focus-stopwatch', '{}');

    final state = await _settled(container);
    await Future<void>.delayed(Duration.zero);

    expect(state.status, SessionStatus.signedOut);
    expect(prefs.getString('upfler-focus-timer'), isNull);
    expect(prefs.getString('upfler-focus-stopwatch'), isNull);
    expect(await storage.readAccess(), isNull);
  });

  test('network failure keeps the session signed in', () async {
    final storage = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final adapter = FakeResponderAdapter((options) => (503, {'detail': 'x'}));
    final container = await _container(adapter, storage);
    final state = await _settled(container);
    expect(state.status, SessionStatus.signedIn);
    expect(await storage.readAccess(), 'a');
  });

  test('a watch bridge error does not affect restore', () async {
    final bridge = RecordingWatchBridge()..error = StateError('watch down');
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a', refresh: 'r'),
      bridge,
    );
    final state = await _settled(container);
    expect(state.status, SessionStatus.signedIn);
    expect(state.user?.username, 'demo');
  });

  test('restore identifies the user by id with the username', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: _jwt('user-uuid'), refresh: 'r'),
      null,
      null,
      analytics,
    );
    await _settled(container);
    await Future<void>.delayed(Duration.zero);
    expect(analytics.identified.single.userId, 'user-uuid');
    expect(analytics.identified.single.properties, {'username': 'demo'});
    expect(analytics.events, isEmpty);
  });

  test('Google login tracks user_logged_in and logout resets', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/google/exchange'
          ? (200, {..._token, 'access_token': _jwt('user-uuid')})
          : (200, _me),
    );
    final container = await _container(
      adapter,
      InMemoryTokenStorage(),
      null,
      (url, scheme) async => 'upfler://auth?code=one-time',
      analytics,
    );
    await _settled(container);
    await container.read(sessionProvider.notifier).loginWithGoogle();
    await Future<void>.delayed(Duration.zero);
    expect(analytics.events.single.name, 'user_logged_in');
    expect(analytics.identified.single.userId, 'user-uuid');

    await container.read(sessionProvider.notifier).logout();
    expect(analytics.resets, 1);
  });

  test('logout tracks user_logged_out before resetting analytics', () async {
    final analytics = _OrderedAnalytics();
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/logout' ? (204, null) : (200, _me),
    );
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: _jwt('user-uuid'), refresh: 'r'),
      null,
      null,
      analytics,
    );
    await _settled(container);

    await container.read(sessionProvider.notifier).logout();

    expect(analytics.calls, ['identify', 'capture:user_logged_out', 'reset']);
  });

  test('logout after account deletion resets without tracking', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/logout' ? (204, null) : (200, _me),
    );
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: _jwt('user-uuid'), refresh: 'r'),
      null,
      null,
      analytics,
    );
    await _settled(container);

    await container.read(sessionProvider.notifier).logout(track: false);

    expect(analytics.events, isEmpty);
    expect(analytics.resets, 1);
  });

  test('handleAuthFailure resets analytics for a signed in user', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: _jwt('user-uuid'), refresh: 'r'),
      null,
      null,
      analytics,
    );
    await _settled(container);

    container.read(sessionProvider.notifier).handleAuthFailure();

    expect(analytics.resets, 1);
    expect(analytics.events, isEmpty);
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
  });

  test('a failed Google exchange does not track user_logged_in', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/google/exchange'
          ? (400, {'detail': 'Invalid code'})
          : (200, _me),
    );
    final container = await _container(
      adapter,
      InMemoryTokenStorage(),
      null,
      (url, scheme) async => 'upfler://auth?code=one-time',
      analytics,
    );
    await _settled(container);

    await expectLater(
      container.read(sessionProvider.notifier).loginWithGoogle(),
      throwsA(anything),
    );

    expect(analytics.events, isEmpty);
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
  });

  test('a failed refresh marks the session as expired', () async {
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: _jwt('user-uuid'), refresh: 'r'),
      null,
      null,
      FakeAnalytics(),
    );
    await _settled(container);
    expect(container.read(sessionProvider).expired, isFalse);

    container.read(sessionProvider.notifier).handleAuthFailure();
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
    expect(container.read(sessionProvider).expired, isTrue);

    container.read(sessionProvider.notifier).dismissExpired();
    expect(container.read(sessionProvider).expired, isFalse);
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
  });

  test('a manual logout is not an expired session', () async {
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: _jwt('user-uuid'), refresh: 'r'),
      null,
      null,
      FakeAnalytics(),
    );
    await _settled(container);

    await container.read(sessionProvider.notifier).logout();
    expect(container.read(sessionProvider).expired, isFalse);
  });

  group('fast boot', () {
    const home = ['/social/feed', '/habits/me', '/notifications/unread-count'];

    test('Google login loads the user and home data in parallel', () async {
      final meGate = Completer<void>();
      final adapter = FakeResponderAdapter((options) async {
        switch (options.path) {
          case '/auth/google/exchange':
            return (200, _token);
          case '/users/me':
            await meGate.future;
            return (200, _me);
          default:
            return (200, <String, dynamic>{});
        }
      });
      final container = await _container(
        adapter,
        InMemoryTokenStorage(),
        null,
        (url, scheme) async => 'upfler://auth?code=one-time',
      );
      await _settled(container);

      final login = container.read(sessionProvider.notifier).loginWithGoogle();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final paths = [for (final r in adapter.requests) r.path];
      expect(paths.first, '/auth/google/exchange');
      expect(paths.skip(1), containsAll(['/users/me', ...home]));
      expect(container.read(sessionProvider).isSignedIn, isFalse);

      meGate.complete();
      await login;
      expect(container.read(sessionProvider).user?.username, 'demo');
    });

    test('restore with a cached user signs in before /users/me', () async {
      final meGate = Completer<void>();
      final adapter = FakeResponderAdapter((options) async {
        if (options.path == '/users/me') {
          await meGate.future;
          return (200, {..._me, 'first_name': 'Fresh'});
        }
        return (200, <String, dynamic>{});
      });
      final container = await _container(
        adapter,
        InMemoryTokenStorage(access: 'a', refresh: 'r'),
      );
      await container
          .read(sessionUserCacheProvider)
          .write(UserMe.fromJson(_me));

      final state = await _settled(container);
      expect(state.isSignedIn, isTrue);
      expect(state.user?.firstName, 'Demo');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(meGate.isCompleted, isFalse);
      expect([
        for (final r in adapter.requests) r.path,
      ], containsAll(['/users/me', ...home]));

      meGate.complete();
      await _drain();
      expect(container.read(sessionProvider).user?.firstName, 'Fresh');
      expect(
        container.read(sessionUserCacheProvider).read()?.firstName,
        'Fresh',
      );
    });

    test('logout forgets the cached user', () async {
      final adapter = FakeResponderAdapter((options) => (200, _me));
      final container = await _container(
        adapter,
        InMemoryTokenStorage(access: 'a', refresh: 'r'),
      );
      await _settled(container);
      await _drain();
      expect(container.read(sessionUserCacheProvider).read(), isNotNull);

      await container.read(sessionProvider.notifier).logout();
      await _drain();
      expect(container.read(sessionUserCacheProvider).read(), isNull);
    });

    test('a rejected restore drops a stale cached user', () async {
      final adapter = FakeResponderAdapter(
        (options) => (401, {'detail': 'nope'}),
      );
      final container = await _container(
        adapter,
        InMemoryTokenStorage(access: 'a', refresh: 'r'),
      );
      await container
          .read(sessionUserCacheProvider)
          .write(UserMe.fromJson(_me));
      await _settled(container);
      await _drain();

      expect(container.read(sessionProvider).isSignedIn, isFalse);
      expect(container.read(sessionUserCacheProvider).read(), isNull);
    });

    test(
      'an expired session never serves its prefetch to the next user',
      () async {
        Map<String, dynamic> habit(String name) => {
          'template_id': name,
          'name': name,
          'value': 0,
          'streak': 0,
          'target_value': 1,
          'unit_name': null,
          'unit_abbreviation': null,
          'min_value': 0,
          'target_type': 'DAILY',
          'publishing_type': 'PRIVATE',
        };
        final adapter = FakeResponderAdapter((options) {
          final user = options.headers['Authorization'] == 'Bearer b-access'
              ? 'b'
              : 'a';
          return switch (options.path) {
            '/users/me' => (200, {..._me, 'username': user}),
            '/habits/me' => (200, [habit('habit-$user')]),
            _ => (200, <String, dynamic>{}),
          };
        });
        final container = await _container(
          adapter,
          InMemoryTokenStorage(access: 'a-access', refresh: 'a-refresh'),
        );
        await _settled(container);
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(adapter.countFor('/habits/me'), 1);

        container.read(sessionProvider.notifier).handleAuthFailure();
        await container
            .read(sessionProvider.notifier)
            .applyTokens(
              const Token(accessToken: 'b-access', refreshToken: 'b-refresh'),
            );
        expect(container.read(currentUsernameProvider), 'b');

        final habits = await container
            .read(habitsRepositoryProvider)
            .fetchMine();
        expect(habits.single.name, 'habit-b');
      },
    );
  });
}
