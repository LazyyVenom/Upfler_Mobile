import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_config.dart';
import 'package:upfler_mobile/core/analytics/posthog_analytics.dart';
import 'package:upfler_mobile/core/analytics/user_id.dart';

String _jwt(Map<String, Object> claims) {
  String part(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.${part(claims)}.sig';
}

void main() {
  test('setupAnalytics returns a no-op when the key is empty', () async {
    final analytics = await setupAnalytics(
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

  test('environment follows the API base URL', () {
    expect(environmentFor('https://upfler.totest.fyi'), 'test');
    expect(environmentFor('https://api.upfler.com'), 'production');
    expect(environmentFor('https://upfler.com'), 'production');
    expect(environmentFor('http://localhost:8000'), 'development');
    expect(environmentFor('http://10.0.2.2:8000'), 'development');
    expect(environmentFor('http://192.168.1.4:8000'), 'development');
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
}
