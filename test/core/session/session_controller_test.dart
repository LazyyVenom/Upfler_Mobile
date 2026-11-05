import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/storage/watch_sync_token_storage.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';

import '../../support/fake_analytics.dart';
import '../../support/fake_responder_adapter.dart';
import '../../support/fake_watch_bridge.dart';
import '../../support/in_memory_token_storage.dart';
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
]) async {
  final container = ProviderContainer(
    overrides: [
      ...await testOverrides(
        adapter: adapter,
        storage: storage,
        watchBridge: watchBridge,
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
  return '${part({'alg': 'HS256'})}.${part({'id': userId})}.sig';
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
        (options) => options.path == '/auth/google/mobile/exchange'
            ? (200, _token)
            : (200, _me),
      );
      final container = await _container(
        adapter,
        storage,
        null,
        (url, scheme) async => 'upfler://auth/callback?code=one-time',
      );
      await _settled(container);
      await container.read(sessionProvider.notifier).loginWithGoogle();
      expect(container.read(sessionProvider).user?.username, 'demo');
      expect(await storage.readAccess(), 'new-access');
      expect(adapter.requests.first.path, '/auth/google/mobile/exchange');
      expect(adapter.requests.first.data, {'code': 'one-time'});
    },
  );

  test('Google login pushes the new session to the watch', () async {
    final bridge = RecordingWatchBridge();
    final adapter = FakeResponderAdapter(
      (options) => options.path == '/auth/google/mobile/exchange'
          ? (200, _token)
          : (200, _me),
    );
    final container = await _container(
      adapter,
      WatchSyncTokenStorage(InMemoryTokenStorage(), bridge),
      bridge,
      (url, scheme) async => 'upfler://auth/callback?code=one-time',
    );
    await _settled(container);
    await container.read(sessionProvider.notifier).loginWithGoogle();
    expect(bridge.sessions.last, (
      access: 'new-access',
      refresh: 'new-refresh',
      baseUrl: Env.apiBaseUrl,
    ));
  });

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

  test('restore pushes stored tokens to the watch', () async {
    final bridge = RecordingWatchBridge();
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a', refresh: 'r'),
      bridge,
    );
    await _settled(container);
    expect(bridge.sessions.single, (
      access: 'a',
      refresh: 'r',
      baseUrl: Env.apiBaseUrl,
    ));
  });

  test('restore does not push to the watch without a refresh token', () async {
    final bridge = RecordingWatchBridge();
    final adapter = FakeResponderAdapter((options) => (200, _me));
    final container = await _container(
      adapter,
      InMemoryTokenStorage(access: 'a'),
      bridge,
    );
    await _settled(container);
    expect(bridge.sessions, isEmpty);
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
      (options) => options.path == '/auth/google/mobile/exchange'
          ? (200, {..._token, 'access_token': _jwt('user-uuid')})
          : (200, _me),
    );
    final container = await _container(
      adapter,
      InMemoryTokenStorage(),
      null,
      (url, scheme) async => 'upfler://auth/callback?code=one-time',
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
    expect(container.read(sessionProvider).status, SessionStatus.signedOut);
  });
}
