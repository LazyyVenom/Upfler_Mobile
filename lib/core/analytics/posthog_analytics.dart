import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_config.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/analytics/screen_name.dart';

const _setupTimeout = Duration(seconds: 3);

class PosthogAnalytics implements Analytics {
  PosthogAnalytics(
    this.environment, {
    String? platform,
    this.appVersion,
    Posthog? client,
  }) : platform = platform ?? platformName(),
       _client = client ?? Posthog();

  final String environment;
  final String platform;
  final String? appVersion;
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

  void registerSuperProperties() {
    _run(() => _client.register(AnalyticsProps.environment, environment));
    _run(() => _client.register(AnalyticsProps.platform, platform));
    final version = appVersion;
    if (version != null) {
      _run(() => _client.register(AnalyticsProps.appVersion, version));
    }
  }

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
    registerSuperProperties();
  }

  @override
  void screen(String name) => _run(() => _client.screen(screenName: name));

  @override
  void reportError(
    Object error,
    StackTrace? stackTrace, {
    Map<String, Object> context = const {},
  }) => _run(
    () => _client.captureException(
      error: error,
      stackTrace: stackTrace,
      properties: context.isEmpty ? null : context,
    ),
  );

  @override
  NavigatorObserver navigatorObserver() => PosthogObserver(
    nameExtractor: (settings) => screenNameFor(settings.name),
  );
}

String platformName() {
  if (kIsWeb) return 'web';
  return switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'ios',
    TargetPlatform.android => 'android',
    final other => other.name.toLowerCase(),
  };
}

PostHogConfig posthogConfigFor(AnalyticsConfig config) {
  final posthog = PostHogConfig(config.apiKey)
    ..host = config.host
    ..captureApplicationLifecycleEvents = true
    ..personProfiles = PostHogPersonProfiles.identifiedOnly
    ..sessionReplay = true;
  posthog.sessionReplayConfig
    ..maskAllTexts = true
    ..maskAllImages = true;
  posthog.errorTrackingConfig
    ..captureFlutterErrors = true
    ..capturePlatformDispatcherErrors = true
    ..inAppIncludes.add('upfler_mobile');
  return posthog;
}

Future<String?> appVersionName() async {
  try {
    final info = await PackageInfo.fromPlatform().timeout(_setupTimeout);
    return info.version.isEmpty ? null : info.version;
  } on Object {
    return null;
  }
}

Future<Analytics> setupAnalytics(AnalyticsConfig config) async {
  if (!config.enabled) return const NoopAnalytics();
  final version = appVersionName();
  try {
    await Posthog().setup(posthogConfigFor(config)).timeout(_setupTimeout);
  } on TimeoutException {
    return PosthogAnalytics(config.environment, appVersion: await version)
      ..registerSuperProperties();
  } on Object {
    return const NoopAnalytics();
  }
  return PosthogAnalytics(config.environment, appVersion: await version)
    ..registerSuperProperties();
}
