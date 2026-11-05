import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_config.dart';
import 'package:upfler_mobile/core/analytics/screen_name.dart';

const _setupTimeout = Duration(seconds: 3);

class PosthogAnalytics implements Analytics {
  PosthogAnalytics(this.environment, {Posthog? client})
    : _client = client ?? Posthog();

  final String environment;
  final Posthog _client;

  @override
  bool get enabled => true;

  void _run(Future<void> Function() call) {
    try {
      unawaited(call().catchError((Object _) {}));
    } on Object {
      return;
    }
  }

  void registerEnvironment() =>
      _run(() => _client.register('environment', environment));

  @override
  void capture(String event, [Map<String, Object> properties = const {}]) =>
      _run(
        () => _client.capture(
          eventName: event,
          properties: properties.isEmpty ? null : properties,
        ),
      );

  @override
  void identify(String userId, {Map<String, Object> properties = const {}}) =>
      _run(
        () => _client.identify(
          userId: userId,
          userProperties: properties.isEmpty ? null : properties,
        ),
      );

  @override
  void reset() {
    _run(_client.reset);
    registerEnvironment();
  }

  @override
  void screen(String name) => _run(() => _client.screen(screenName: name));

  @override
  NavigatorObserver navigatorObserver() => PosthogObserver(
    nameExtractor: (settings) => screenNameFor(settings.name),
  );
}

PostHogTextMask _maskInputsOnly(String text, Widget widget) =>
    widget is EditableText
    ? const PostHogTextMask.all()
    : const PostHogTextMask.none();

PostHogConfig posthogConfigFor(AnalyticsConfig config) {
  final posthog = PostHogConfig(config.apiKey)
    ..host = config.host
    ..captureApplicationLifecycleEvents = true
    ..personProfiles = PostHogPersonProfiles.identifiedOnly
    ..sessionReplay = true;
  posthog.sessionReplayConfig
    ..maskAllTexts = false
    ..maskAllImages = false
    ..textMaskPolicy = _maskInputsOnly;
  posthog.errorTrackingConfig
    ..captureFlutterErrors = true
    ..capturePlatformDispatcherErrors = true
    ..inAppIncludes.add('upfler_mobile');
  return posthog;
}

Future<Analytics> setupAnalytics(AnalyticsConfig config) async {
  if (!config.enabled) return const NoopAnalytics();
  try {
    await Posthog().setup(posthogConfigFor(config)).timeout(_setupTimeout);
  } on TimeoutException {
    return PosthogAnalytics(config.environment)..registerEnvironment();
  } on Object {
    return const NoopAnalytics();
  }
  return PosthogAnalytics(config.environment)..registerEnvironment();
}
