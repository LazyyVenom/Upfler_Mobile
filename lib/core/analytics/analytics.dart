import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class Analytics {
  bool get enabled;

  void capture(String event, [Map<String, Object> properties = const {}]);

  void identify(String userId, {Map<String, Object> properties = const {}});

  void reset();

  void screen(String name);

  void reportError(
    Object error,
    StackTrace? stackTrace, {
    Map<String, Object> context = const {},
  });

  NavigatorObserver? navigatorObserver();
}

class NoopAnalytics implements Analytics {
  const NoopAnalytics();

  @override
  bool get enabled => false;

  @override
  void capture(String event, [Map<String, Object> properties = const {}]) {}

  @override
  void identify(String userId, {Map<String, Object> properties = const {}}) {}

  @override
  void reset() {}

  @override
  void screen(String name) {}

  @override
  void reportError(
    Object error,
    StackTrace? stackTrace, {
    Map<String, Object> context = const {},
  }) {}

  @override
  NavigatorObserver? navigatorObserver() => null;
}

final analyticsProvider = Provider<Analytics>((ref) => const NoopAnalytics());

extension AnalyticsRef on Ref {
  void track(String event, [Map<String, Object> properties = const {}]) =>
      read(analyticsProvider).capture(event, properties);
}

extension AnalyticsWidgetRef on WidgetRef {
  void track(String event, [Map<String, Object> properties = const {}]) =>
      read(analyticsProvider).capture(event, properties);
}
