import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';

import '../../support/fake_analytics.dart';
import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import '../../support/in_memory_token_storage.dart';
import '../../support/settle.dart';

final t0 = DateTime.utc(2026, 10, 14, 9).millisecondsSinceEpoch;

const habitTemplateId = 'e7f8a9b0-c1d2-4e3f-8a4b-5c6d7e8f9a0b';

class FakeClock {
  FakeClock(this.now);

  int now;

  int call() => now;
}

const defaultSettingsJson = {
  'focus_minutes': 25,
  'short_break_minutes': 5,
  'long_break_minutes': 15,
  'long_break_interval': 4,
  'auto_log': true,
  'default_template_id': null,
};

Map<String, dynamic> habitJson({
  String templateId = habitTemplateId,
  String name = 'Deep work',
  String unitName = 'minutes',
  String unitAbbreviation = 'min',
}) {
  return {
    'template_id': templateId,
    'name': name,
    'value': 0.0,
    'streak': 0,
    'target_value': 120.0,
    'unit_name': unitName,
    'unit_abbreviation': unitAbbreviation,
  };
}

Map<String, dynamic> sessionFromRequest(
  Map<String, dynamic> body, {
  String id = 'sess-1',
}) {
  return {
    'id': id,
    'kind': body['kind'],
    'mode': body['mode'],
    'template_id': body['template_id'],
    'planned_seconds': body['planned_seconds'],
    'duration_seconds': body['duration_seconds'],
    'started_at': body['started_at'],
    'ended_at': body['ended_at'],
    'completed': body['completed'],
    'habit_log_id': null,
    'logged_value': null,
    'client_session_id': body['client_session_id'],
    'rewards': null,
  };
}

const focusTestUsername = 'demo';

const _me = {
  'email': 'demo@upfler.test',
  'username': focusTestUsername,
  'first_name': 'Demo',
  'xp_points': 0,
  'timezone': 'UTC',
};

FakeResponderAdapter focusAdapter({
  (int, Object?) Function(RequestOptions options)? postSession,
  (int, Object?) Function(RequestOptions options)? putSettings,
  (int, Object?) Function(RequestOptions options)? getSessions,
  List<Map<String, dynamic>> habits = const [],
  List<Map<String, dynamic>> sessions = const [],
  Map<String, dynamic>? petsMe,
}) {
  return FakeResponderAdapter((options) {
    final method = options.method;
    final path = options.path;
    if (method == 'POST' && path == '/focus/sessions') {
      if (postSession != null) {
        return postSession(options);
      }
      final body = Map<String, dynamic>.from(options.data as Map);
      return (201, sessionFromRequest(body));
    }
    if (method == 'PUT' && path == '/focus/settings') {
      if (putSettings != null) {
        return putSettings(options);
      }
      return (200, options.data);
    }
    if (method == 'GET' && path == '/users/me') {
      return (200, _me);
    }
    if (method == 'GET' && path == '/focus/settings') {
      return (200, defaultSettingsJson);
    }
    if (method == 'GET' && path == '/focus/sessions') {
      if (getSessions != null) {
        return getSessions(options);
      }
      return (200, sessions);
    }
    if (method == 'GET' && path == '/focus/stats') {
      return (
        200,
        {'total_seconds': 0, 'sessions_count': 0, 'by_day': [], 'by_habit': []},
      );
    }
    if (method == 'GET' && path == '/habits/me') {
      return (200, habits);
    }
    if (method == 'GET' && path == '/pets/me' && petsMe != null) {
      return (200, petsMe);
    }
    if (method == 'DELETE' && path.startsWith('/focus/sessions/')) {
      return (204, null);
    }
    return (404, {'detail': 'not found'});
  });
}

Future<ProviderContainer> focusContainer({
  required FakeResponderAdapter adapter,
  required FakeClock clock,
  Map<String, String> storedValues = const {},
  FakeAnalytics? analytics,
}) async {
  final overrides = await testOverrides(
    adapter: adapter,
    storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
  );
  final prefs = await SharedPreferences.getInstance();
  for (final entry in storedValues.entries) {
    await prefs.setString(entry.key, entry.value);
  }
  final container = ProviderContainer(
    overrides: [
      ...overrides,
      focusNowMsProvider.overrideWithValue(clock.call),
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
    ],
  );
  addTearDown(container.dispose);
  container.read(sessionProvider);
  await settleAsync();
  return container;
}

Future<Map<String, String>> focusStoredValues() async {
  final prefs = await SharedPreferences.getInstance();
  return {
    for (final key in prefs.getKeys())
      if (key.startsWith('upfler-focus-')) key: prefs.getString(key)!,
  };
}

List<RecordedRequest> requestsTo(
  FakeResponderAdapter adapter,
  String method,
  String path,
) {
  return adapter.requests
      .where((r) => r.method == method && r.path == path)
      .toList();
}

String encodeJson(Object value) => jsonEncode(value);

void ensureBinding() => TestWidgetsFlutterBinding.ensureInitialized();
