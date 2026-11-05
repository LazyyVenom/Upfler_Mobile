import 'package:flutter/widgets.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';

typedef CapturedEvent = ({String name, Map<String, Object> properties});

class FakeAnalytics implements Analytics {
  final events = <CapturedEvent>[];
  final identified = <({String userId, Map<String, Object> properties})>[];
  final screens = <String>[];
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
  NavigatorObserver? navigatorObserver() => null;
}
