import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_config.dart';
import 'package:upfler_mobile/core/analytics/posthog_analytics.dart';
import 'package:upfler_mobile/core/analytics/user_id.dart';

String _jwt(Map<String, Object> claims) {
  String part(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.${part(claims)}.sig';
}

class _RecordingPosthog implements Posthog {
  final calls = <String>[];
  final registered = <String, Object>{};
  final setupDone = Completer<void>();

  @override
  Future<void> setup(PostHogConfig config) {
    calls.add('setup');
    return setupDone.future;
  }

  @override
  Future<void> register(String key, Object value) async {
    calls.add('register:$key');
    registered[key] = value;
  }

  @override
  Future<void> reset() async => calls.add('reset');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('startAnalytics returns a no-op when the key is empty', () async {
    final analytics = startAnalytics(
      const AnalyticsConfig(
        apiKey: '',
        host: defaultPosthogHost,
        environment: 'development',
      ),
    );

    expect(analytics, isA<NoopAnalytics>());
    expect(analytics.enabled, isFalse);
    expect(analytics.navigatorObserver(), isNull);
    analytics
      ..capture('habit_logged', {'habit_id': 'h1'})
      ..identify('u1', properties: {'username': 'a'})
      ..reset();
  });

  test('default analytics provider is a no-op', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(analyticsProvider), isA<NoopAnalytics>());
  });

  test('environment defaults to the build mode', () {
    expect(environmentFor('', release: true), 'production');
    expect(environmentFor('', release: false), 'development');
    expect(environmentFor('  ', release: true), 'production');
  });

  test('APP_ENV overrides the build mode default', () {
    expect(environmentFor('test', release: true), 'test');
    expect(environmentFor(' Staging ', release: false), 'staging');
    expect(environmentFor('production', release: false), 'production');
  });

  test('config enabled only with a key', () {
    expect(
      const AnalyticsConfig(
        apiKey: 'k',
        host: 'h',
        environment: 'test',
      ).enabled,
      isTrue,
    );
    expect(
      const AnalyticsConfig(apiKey: '', host: 'h', environment: 'test').enabled,
      isFalse,
    );
  });

  test('userIdFromAccessToken reads the sub claim', () {
    expect(
      userIdFromAccessToken(_jwt({'sub': 'b2c1e9a0-uuid', 'type': 'access'})),
      'b2c1e9a0-uuid',
    );
    expect(userIdFromAccessToken(_jwt({'id': 'legacy'})), isNull);
    expect(userIdFromAccessToken('not-a-jwt'), isNull);
    expect(userIdFromAccessToken('a.!!!.c'), isNull);
    expect(userIdFromAccessToken(null), isNull);
  });

  test('session replay masks all text and images', () {
    final config = posthogConfigFor(
      const AnalyticsConfig(
        apiKey: 'k',
        host: 'https://ph.test',
        environment: 'production',
      ),
    );
    expect(config.sessionReplay, isTrue);
    expect(config.sessionReplayConfig.maskAllTexts, isTrue);
    expect(config.sessionReplayConfig.maskAllImages, isTrue);
  });

  test('super properties include platform and app version', () async {
    final client = _RecordingPosthog();
    PosthogAnalytics(
      'production',
      platform: 'ios',
      appVersion: '1.0.0',
      client: client,
    ).registerSuperProperties();
    await Future<void>.delayed(Duration.zero);

    expect(client.registered, {
      'environment': 'production',
      'platform': 'ios',
      'app_version': '1.0.0',
    });
  });

  test('reset re-registers the super properties', () async {
    final client = _RecordingPosthog();
    PosthogAnalytics(
      'test',
      platform: 'ios',
      appVersion: '2.1.0',
      client: client,
    ).reset();
    await Future<void>.delayed(Duration.zero);

    expect(client.calls, [
      'reset',
      'register:environment',
      'register:platform',
      'register:app_version',
    ]);
  });

  test('a missing app version is not registered', () async {
    final client = _RecordingPosthog();
    PosthogAnalytics(
      'test',
      platform: 'ios',
      client: client,
    ).registerSuperProperties();
    await Future<void>.delayed(Duration.zero);

    expect(client.registered.keys, ['environment', 'platform']);
  });

  test('startAnalytics does not wait for setup or the app version', () async {
    final client = _RecordingPosthog();
    final version = Completer<String?>();
    final analytics = startAnalytics(
      const AnalyticsConfig(
        apiKey: 'k',
        host: defaultPosthogHost,
        environment: 'test',
      ),
      client: client,
      version: () => version.future,
    );
    await Future<void>.delayed(Duration.zero);

    expect(analytics, isA<PosthogAnalytics>());
    expect(client.setupDone.isCompleted, isFalse);
    expect(client.calls.first, 'setup');
    expect(client.registered.keys, ['environment', 'platform']);

    version.complete('3.0.0');
    await Future<void>.delayed(Duration.zero);
    expect(client.registered['app_version'], '3.0.0');
  });
}
