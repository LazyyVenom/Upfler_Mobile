import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/timer/data/focus_repository.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';

import '../../support/fake_responder_adapter.dart';

const _sessionId = 'd4e5f6a7-b8c9-4d0e-8f1a-2b3c4d5e6f70';
const _clientSessionId = '0a1b2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d';
const _templateId = 'e7f8a9b0-c1d2-4e3f-8a4b-5c6d7e8f9a0b';

Map<String, dynamic> _sessionJson({Object? rewards}) => {
  'id': _sessionId,
  'kind': 'TIMER',
  'mode': 'FOCUS',
  'template_id': _templateId,
  'planned_seconds': 1500,
  'duration_seconds': 1500,
  'started_at': '2026-10-14T09:00:00Z',
  'ended_at': '2026-10-14T09:25:00Z',
  'completed': true,
  'habit_log_id': '11111111-2222-4333-8444-555555555555',
  'logged_value': 25.0,
  'client_session_id': _clientSessionId,
  'rewards': rewards,
};

final _settingsJson = {
  'focus_minutes': 25,
  'short_break_minutes': 5,
  'long_break_minutes': 15,
  'long_break_interval': 4,
  'auto_log': true,
  'default_template_id': null,
};

void main() {
  test('createSession posts the session with client_session_id', () async {
    final adapter = FakeResponderAdapter.json(
      _sessionJson(
        rewards: {'xp': 25, 'treats': 1, 'pet_xp': 3, 'chest_tier': null},
      ),
    );
    final repo = FocusRepository(buildFakeDio(adapter));

    final session = await repo.createSession(
      FocusSessionCreate(
        kind: FocusKind.timer,
        plannedSeconds: 1500,
        durationSeconds: 1500,
        startedAt: DateTime.utc(2026, 10, 14, 9),
        endedAt: DateTime.utc(2026, 10, 14, 9, 25),
        clientSessionId: _clientSessionId,
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/focus/sessions');
    expect(request.data, {
      'kind': 'TIMER',
      'mode': 'FOCUS',
      'template_id': null,
      'planned_seconds': 1500,
      'duration_seconds': 1500,
      'started_at': '2026-10-14T09:00:00.000Z',
      'ended_at': '2026-10-14T09:25:00.000Z',
      'completed': true,
      'log_to_habit': true,
      'client_session_id': _clientSessionId,
    });
    expect(session.kind, FocusKind.timer);
    expect(session.mode, FocusMode.focus);
    expect(session.loggedValue, 25.0);
    expect(session.rewards, const RewardSummary(xp: 25, treats: 1, petXp: 3));
  });

  test(
    'createSession sends stopwatch break sessions with enum names',
    () async {
      final adapter = FakeResponderAdapter.json(_sessionJson());
      final repo = FocusRepository(buildFakeDio(adapter));

      await repo.createSession(
        FocusSessionCreate(
          kind: FocusKind.stopwatch,
          mode: FocusMode.longBreak,
          templateId: _templateId,
          durationSeconds: 900,
          startedAt: DateTime.utc(2026, 10, 14, 9),
          endedAt: DateTime.utc(2026, 10, 14, 9, 15),
          completed: false,
          logToHabit: false,
          clientSessionId: _clientSessionId,
        ),
      );

      final data = adapter.requests.single.data as Map<String, dynamic>;
      expect(data['kind'], 'STOPWATCH');
      expect(data['mode'], 'LONG_BREAK');
      expect(data['template_id'], _templateId);
      expect(data['completed'], isFalse);
      expect(data['log_to_habit'], isFalse);
    },
  );

  test('fetchSessions sends date range, template and limit', () async {
    final adapter = FakeResponderAdapter.json([_sessionJson()]);
    final repo = FocusRepository(buildFakeDio(adapter));

    final sessions = await repo.fetchSessions(
      fromDate: DateTime(2026, 10, 1),
      toDate: DateTime(2026, 10, 14),
      templateId: _templateId,
      limit: 10,
    );

    final request = adapter.requests.single;
    expect(request.method, 'GET');
    expect(request.path, '/focus/sessions');
    expect(request.queryParameters, {
      'from_date': '2026-10-01',
      'to_date': '2026-10-14',
      'template_id': _templateId,
      'limit': 10,
    });
    expect(sessions.single.id, _sessionId);
    expect(sessions.single.rewards, isNull);
  });

  test('fetchSessions defaults to limit 50 without filters', () async {
    final adapter = FakeResponderAdapter.json(<Map<String, dynamic>>[]);
    final repo = FocusRepository(buildFakeDio(adapter));

    final sessions = await repo.fetchSessions();

    expect(sessions, isEmpty);
    expect(adapter.requests.single.queryParameters, {'limit': 50});
  });

  test('deleteSession sends revert_log true by default', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = FocusRepository(buildFakeDio(adapter));

    await repo.deleteSession(_sessionId);

    final request = adapter.requests.single;
    expect(request.method, 'DELETE');
    expect(request.path, '/focus/sessions/$_sessionId');
    expect(request.queryParameters, {'revert_log': true});
  });

  test('deleteSession forwards revert_log false', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = FocusRepository(buildFakeDio(adapter));

    await repo.deleteSession(_sessionId, revertLog: false);

    expect(adapter.requests.single.queryParameters, {'revert_log': false});
  });

  test('fetchSettings reads the settings endpoint', () async {
    final adapter = FakeResponderAdapter.json(_settingsJson);
    final repo = FocusRepository(buildFakeDio(adapter));

    final settings = await repo.fetchSettings();

    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/focus/settings');
    expect(settings.focusMinutes, 25);
    expect(settings.longBreakInterval, 4);
    expect(settings.autoLog, isTrue);
    expect(settings.defaultTemplateId, isNull);
  });

  test('updateSettings puts the full settings body', () async {
    final adapter = FakeResponderAdapter.json({
      ..._settingsJson,
      'focus_minutes': 50,
      'default_template_id': _templateId,
    });
    final repo = FocusRepository(buildFakeDio(adapter));

    final settings = await repo.updateSettings(
      const FocusSettings(
        focusMinutes: 50,
        shortBreakMinutes: 5,
        longBreakMinutes: 15,
        longBreakInterval: 4,
        autoLog: true,
        defaultTemplateId: _templateId,
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'PUT');
    expect(request.path, '/focus/settings');
    expect(request.data, {
      'focus_minutes': 50,
      'short_break_minutes': 5,
      'long_break_minutes': 15,
      'long_break_interval': 4,
      'auto_log': true,
      'default_template_id': _templateId,
    });
    expect(settings.focusMinutes, 50);
  });

  test('fetchStats sends the date range and parses breakdowns', () async {
    final adapter = FakeResponderAdapter.json({
      'total_seconds': 3000,
      'sessions_count': 2,
      'by_day': [
        {'date': '2026-10-14', 'seconds': 3000, 'sessions': 2},
      ],
      'by_habit': [
        {'template_id': _templateId, 'seconds': 3000},
      ],
    });
    final repo = FocusRepository(buildFakeDio(adapter));

    final stats = await repo.fetchStats(
      fromDate: DateTime(2026, 10, 1),
      toDate: DateTime(2026, 10, 14),
    );

    final request = adapter.requests.single;
    expect(request.method, 'GET');
    expect(request.path, '/focus/stats');
    expect(request.queryParameters, {
      'from_date': '2026-10-01',
      'to_date': '2026-10-14',
    });
    expect(stats.totalSeconds, 3000);
    expect(stats.sessionsCount, 2);
    expect(stats.byDay.single.date, '2026-10-14');
    expect(stats.byDay.single.sessions, 2);
    expect(stats.byHabit.single.templateId, _templateId);
  });
}
