import 'package:flutter/widgets.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';

typedef CapturedEvent = ({String name, Map<String, Object> properties});
typedef ReportedError = ({Object error, Map<String, Object> context});

class FakeAnalytics implements Analytics {
  final events = <CapturedEvent>[];
  final identified = <({String userId, Map<String, Object> properties})>[];
  final screens = <String>[];
  final errors = <ReportedError>[];
  int resets = 0;

  @override
  bool get enabled => true;

  @override
  void capture(String event, [Map<String, Object> properties = const {}]) =>
      events.add((name: event, properties: properties));

  @override
  void identify(String userId, {Map<String, Object> properties = const {}}) =>
      identified.add((userId: userId, properties: properties));

  @override
  void reset() => resets++;

  @override
  void screen(String name) => screens.add(name);

  @override
  void reportError(
    Object error,
    StackTrace? stackTrace, {
    Map<String, Object> context = const {},
  }) => errors.add((error: error, context: context));

  @override
  NavigatorObserver? navigatorObserver() => null;
}
