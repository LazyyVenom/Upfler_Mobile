import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';

import '../../../support/settle.dart';
import '../focus_test_support.dart';

const _minute = 60 * 1000;

Map<String, dynamic> _completionBody({
  required String clientSessionId,
  required int startMs,
  int durationSeconds = 1500,
  String? templateId,
  bool logToHabit = false,
}) {
  final endMs = startMs + durationSeconds * 1000;
  return {
    'kind': 'TIMER',
    'mode': 'FOCUS',
    'template_id': templateId,
    'planned_seconds': durationSeconds,
    'duration_seconds': durationSeconds,
    'started_at': DateTime.fromMillisecondsSinceEpoch(
      startMs,
      isUtc: true,
    ).toIso8601String(),
    'ended_at': DateTime.fromMillisecondsSinceEpoch(
      endMs,
      isUtc: true,
    ).toIso8601String(),
    'completed': true,
    'log_to_habit': logToHabit,
    'client_session_id': clientSessionId,
  };
}

void main() {
  ensureBinding();

  test('countdown is computed from timestamps, not tick counts', () async {
    final clock = FakeClock(t0);
    final c = await focusContainer(adapter: focusAdapter(), clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    expect(c.read(focusTimerProvider).timeLeftSeconds, 1500);

    clock.now = t0 + 10 * 1000;
    timer.tick();
    expect(c.read(focusTimerProvider).timeLeftSeconds, 1490);

    clock.now = t0 + 10 * _minute;
    timer.tick();
    expect(c.read(focusTimerProvider).timeLeftSeconds, 1500 - 600);
    timer.pause();
  });

  test('pause records pausedAt and resume clears it', () async {
    final clock = FakeClock(t0);
    final c = await focusContainer(adapter: focusAdapter(), clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    expect(c.read(focusTimerProvider).pausedAt, isNull);
    clock.now = t0 + 3 * _minute;
    timer.pause();
    expect(c.read(focusTimerProvider).pausedAt, t0 + 3 * _minute);

    final stored = c.read(focusLocalStoreProvider).readTimer();
    expect(stored?.pausedAt, t0 + 3 * _minute);

    clock.now = t0 + 4 * _minute;
    timer.start();
    expect(c.read(focusTimerProvider).pausedAt, isNull);
    timer.pause();
  });

  test(
    'end after a pause saves a partial session ending at the pause',
    () async {
      final clock = FakeClock(t0);
      final adapter = focusAdapter(habits: [habitJson()]);
      final c = await focusContainer(adapter: adapter, clock: clock);
      await c.read(myHabitsProvider.future);
      final timer = c.read(focusTimerProvider.notifier);
      timer.selectHabit(habitTemplateId);

      timer.start();
      final clientSessionId = c.read(focusTimerProvider).clientSessionId!;
      clock.now = t0 + 4 * _minute;
      timer.pause();
      clock.now = t0 + 6 * _minute;
      timer.start();
      clock.now = t0 + 7 * _minute + 30 * 1000;
      timer.pause();
      clock.now = t0 + 20 * _minute;
      timer.end();
      await settleAsync();

      final posts = requestsTo(adapter, 'POST', '/focus/sessions');
      expect(posts, hasLength(1));
      expect(posts.single.data, {
        'kind': 'TIMER',
        'mode': 'FOCUS',
        'template_id': habitTemplateId,
        'planned_seconds': 1500,
        'duration_seconds': 330,
        'started_at': DateTime.fromMillisecondsSinceEpoch(
          t0,
          isUtc: true,
        ).toIso8601String(),
        'ended_at': DateTime.fromMillisecondsSinceEpoch(
          t0 + 7 * _minute + 30 * 1000,
          isUtc: true,
        ).toIso8601String(),
        'completed': false,
        'log_to_habit': true,
        'client_session_id': clientSessionId,
      });

      final state = c.read(focusTimerProvider);
      expect(state.mode, FocusMode.focus);
      expect(state.isRunning, isFalse);
      expect(state.sessionStartedAt, isNull);
      expect(state.clientSessionId, isNull);
      expect(state.pausedAt, isNull);
      expect(state.timeLeftSeconds, 1500);
      expect(state.sessionsCompleted, 0);
    },
  );

  test(
    'a partial session does not log to the habit when auto log is off',
    () async {
      final clock = FakeClock(t0);
      final adapter = focusAdapter(habits: [habitJson()]);
      final c = await focusContainer(
        adapter: adapter,
        clock: clock,
        storedValues: {
          focusTimerStorageKey: encodeJson({
            'mode': 'FOCUS',
            'durationMinutes': 25,
            'timeLeftSeconds': 1200,
            'isRunning': false,
            'targetEndTime': null,
            'pausedAt': t0 + 5 * _minute,
            'sessionsCompleted': 2,
            'sessionStartedAt': DateTime.fromMillisecondsSinceEpoch(
              t0,
              isUtc: true,
            ).toIso8601String(),
            'clientSessionId': 'cid-paused',
            'selectedHabitId': habitTemplateId,
            'autoLogOnComplete': false,
          }),
        },
      );
      await c.read(myHabitsProvider.future);
      clock.now = t0 + 30 * _minute;
      c.read(focusTimerProvider.notifier).end();
      await settleAsync();

      final body =
          requestsTo(adapter, 'POST', '/focus/sessions').single.data as Map;
      expect(body['duration_seconds'], 300);
      expect(body['completed'], isFalse);
      expect(body['log_to_habit'], isFalse);
      expect(body['template_id'], habitTemplateId);
      expect(
        body['ended_at'],
        DateTime.fromMillisecondsSinceEpoch(
          t0 + 5 * _minute,
          isUtc: true,
        ).toIso8601String(),
      );
      expect(c.read(focusTimerProvider).sessionsCompleted, 2);
    },
  );

  test('end under ten seconds discards without a session', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 9 * 1000;
    timer.pause();
    timer.end();
    await settleAsync();

    expect(requestsTo(adapter, 'POST', '/focus/sessions'), isEmpty);
    expect(c.read(focusTimerProvider).sessionStartedAt, isNull);
    expect(c.read(focusTimerProvider).timeLeftSeconds, 1500);
    expect(await focusStoredValues(), isEmpty);
  });

  test('end at ten seconds saves a partial session', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 10 * 1000;
    timer.pause();
    timer.end();
    await settleAsync();

    final posts = requestsTo(adapter, 'POST', '/focus/sessions');
    expect((posts.single.data as Map)['duration_seconds'], 10);
    expect((posts.single.data as Map)['completed'], isFalse);
  });

  test('end during a break does nothing', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 1500 * 1000;
    timer.tick();
    await settleAsync();
    timer.start();
    clock.now = t0 + 1560 * 1000;
    timer.pause();
    timer.end();
    await settleAsync();

    expect(requestsTo(adapter, 'POST', '/focus/sessions'), hasLength(1));
    expect(c.read(focusTimerProvider).mode, FocusMode.shortBreak);
    expect(c.read(focusTimerProvider).sessionStartedAt, isNotNull);
  });

  test('completion marks lastCompletedAt until the next start', () async {
    final clock = FakeClock(t0);
    final c = await focusContainer(adapter: focusAdapter(), clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 1500 * 1000;
    timer.tick();
    await settleAsync();
    expect(c.read(focusTimerProvider).lastCompletedAt, t0 + 1500 * 1000);

    timer.start();
    expect(c.read(focusTimerProvider).lastCompletedAt, isNull);
    timer.pause();
  });

  test('end after the target time completes the full session', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 26 * _minute;
    timer.end();
    await settleAsync();

    final posts = requestsTo(adapter, 'POST', '/focus/sessions');
    expect(posts, hasLength(1));
    expect((posts.single.data as Map)['duration_seconds'], 1500);
    expect(c.read(focusTimerProvider).sessionsCompleted, 1);
  });

  test('pause keeps the remaining time and resume continues from it', () async {
    final clock = FakeClock(t0);
    final c = await focusContainer(adapter: focusAdapter(), clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 100 * 1000;
    timer.pause();
    expect(c.read(focusTimerProvider).isRunning, isFalse);
    expect(c.read(focusTimerProvider).timeLeftSeconds, 1400);

    clock.now = t0 + 500 * 1000;
    timer.start();
    clock.now = t0 + 510 * 1000;
    timer.tick();
    expect(c.read(focusTimerProvider).timeLeftSeconds, 1390);
    timer.pause();
  });

  test('completion posts one session body with the stable client id', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    final clientSessionId = c.read(focusTimerProvider).clientSessionId!;

    clock.now = t0 + 1500 * 1000;
    timer.tick();
    await settleAsync();
    timer.tick();
    await settleAsync();

    final posts = requestsTo(adapter, 'POST', '/focus/sessions');
    expect(posts, hasLength(1));
    expect(
      posts.single.data,
      _completionBody(clientSessionId: clientSessionId, startMs: t0),
    );

    final state = c.read(focusTimerProvider);
    expect(state.mode, FocusMode.shortBreak);
    expect(state.durationMinutes, 5);
    expect(state.timeLeftSeconds, 300);
    expect(state.sessionsCompleted, 1);
    expect(state.isRunning, isFalse);
    expect(state.clientSessionId, isNull);
  });

  test(
    'completion logs to the attached habit only when auto log is on',
    () async {
      final clock = FakeClock(t0);
      final adapter = focusAdapter(habits: [habitJson()]);
      final c = await focusContainer(
        adapter: adapter,
        clock: clock,
        storedValues: {
          focusTimerStorageKey: _timerJson(
            targetEndTime: t0 + 1500 * 1000,
            clientSessionId: 'cid-habit',
            selectedHabitId: habitTemplateId,
            autoLog: true,
          ),
        },
      );
      await c.read(myHabitsProvider.future);
      c.read(focusTimerProvider);
      await settleAsync();
      clock.now = t0 + 1500 * 1000;
      c.read(focusTimerProvider.notifier).tick();
      await settleAsync();

      final posts = requestsTo(adapter, 'POST', '/focus/sessions');
      expect(posts, hasLength(1));
      expect(
        posts.single.data,
        _completionBody(
          clientSessionId: 'cid-habit',
          startMs: t0,
          templateId: habitTemplateId,
          logToHabit: true,
        ),
      );
    },
  );

  test(
    'restart after the end time completes the run from stored timestamps',
    () async {
      final clock = FakeClock(t0 + 1600 * 1000);
      final adapter = focusAdapter();
      final c = await focusContainer(
        adapter: adapter,
        clock: clock,
        storedValues: {
          focusTimerStorageKey: _timerJson(
            targetEndTime: t0 + 1500 * 1000,
            clientSessionId: 'cid-restart',
          ),
        },
      );
      c.read(focusTimerProvider);
      await settleAsync();

      final posts = requestsTo(adapter, 'POST', '/focus/sessions');
      expect(posts, hasLength(1));
      expect(
        posts.single.data,
        _completionBody(clientSessionId: 'cid-restart', startMs: t0),
      );
      expect(c.read(focusTimerProvider).mode, FocusMode.shortBreak);
    },
  );

  test(
    'restart mid-run resumes the countdown from the stored end time',
    () async {
      final clock = FakeClock(t0 + 2 * _minute);
      final c = await focusContainer(
        adapter: focusAdapter(),
        clock: clock,
        storedValues: {
          focusTimerStorageKey: _timerJson(
            targetEndTime: t0 + 10 * _minute,
            clientSessionId: 'cid-running',
          ),
        },
      );
      c.read(focusTimerProvider);
      await settleAsync();

      final state = c.read(focusTimerProvider);
      expect(state.isRunning, isTrue);
      expect(state.timeLeftSeconds, 8 * 60);
      c.read(focusTimerProvider.notifier).pause();
    },
  );

  test(
    'a failed completion stays in the pending queue and is retried once',
    () async {
      final clock = FakeClock(t0);
      var fail = true;
      final adapter = focusAdapter(
        postSession: (options) {
          if (fail) {
            return (500, {'detail': 'boom'});
          }
          return (
            201,
            sessionFromRequest(Map<String, dynamic>.from(options.data as Map)),
          );
        },
      );
      final c = await focusContainer(adapter: adapter, clock: clock);
      final timer = c.read(focusTimerProvider.notifier);

      timer.start();
      final clientSessionId = c.read(focusTimerProvider).clientSessionId!;
      clock.now = t0 + 1500 * 1000;
      timer.tick();
      await settleAsync();

      final pending = c.read(focusSessionsProvider).pending;
      expect(pending.map((p) => p.clientSessionId), [clientSessionId]);
      expect(
        c
            .read(focusLocalStoreProvider)
            .readPending(
              focusTestUsername,
              now: DateTime.fromMillisecondsSinceEpoch(t0, isUtc: true),
            )
            .map((p) => p.clientSessionId),
        [clientSessionId],
      );

      fail = false;
      await c.read(focusSessionsProvider.notifier).retryPending();
      await settleAsync();

      expect(c.read(focusSessionsProvider).pending, isEmpty);
      final posts = requestsTo(adapter, 'POST', '/focus/sessions');
      expect(posts, hasLength(2));
      expect(posts.map((p) => (p.data as Map)['client_session_id']).toSet(), {
        clientSessionId,
      });
    },
  );

  test(
    'a permanent rejection drops the session from the pending queue',
    () async {
      final clock = FakeClock(t0);
      final c = await focusContainer(
        adapter: focusAdapter(postSession: (_) => (422, {'detail': 'bad'})),
        clock: clock,
      );
      final timer = c.read(focusTimerProvider.notifier);
      timer.start();
      clock.now = t0 + 1500 * 1000;
      timer.tick();
      await settleAsync();

      expect(c.read(focusSessionsProvider).pending, isEmpty);
      expect(
        c
            .read(focusLocalStoreProvider)
            .readPending(
              focusTestUsername,
              now: DateTime.fromMillisecondsSinceEpoch(t0, isUtc: true),
            ),
        isEmpty,
      );
    },
  );

  test('custom minutes reset the idle timer and save focus_minutes', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    await c.read(focusSessionsProvider.notifier).fetchSettings();

    c.read(focusTimerProvider.notifier).setCustomMinutes(40);
    await settleAsync();

    final state = c.read(focusTimerProvider);
    expect(state.durationMinutes, 40);
    expect(state.timeLeftSeconds, 2400);

    final puts = requestsTo(adapter, 'PUT', '/focus/settings');
    expect(puts, hasLength(1));
    expect(puts.single.data, {...defaultSettingsJson, 'focus_minutes': 40});
    expect(c.read(focusSessionsProvider).settings?.focusMinutes, 40);
  });

  test('a failed settings save rolls back and reports it', () async {
    final clock = FakeClock(t0);
    final c = await focusContainer(
      adapter: focusAdapter(putSettings: (_) => (500, {'detail': 'x'})),
      clock: clock,
    );
    await c.read(focusSessionsProvider.notifier).fetchSettings();

    await c
        .read(focusSessionsProvider.notifier)
        .saveSettings((s) => s.copyWith(longBreakMinutes: 30));

    expect(c.read(focusSessionsProvider).settings?.longBreakMinutes, 15);
    expect(
      c.read(focusNoticesProvider).map((n) => n.text),
      contains('Failed to save settings'),
    );
  });
}

String _timerJson({
  required int targetEndTime,
  required String clientSessionId,
  String? selectedHabitId,
  bool autoLog = true,
}) {
  return encodeJson({
    'mode': 'FOCUS',
    'durationMinutes': 25,
    'timeLeftSeconds': 0,
    'isRunning': true,
    'targetEndTime': targetEndTime,
    'sessionsCompleted': 0,
    'sessionStartedAt': DateTime.fromMillisecondsSinceEpoch(
      targetEndTime - 1500 * 1000,
      isUtc: true,
    ).toIso8601String(),
    'clientSessionId': clientSessionId,
    'selectedHabitId': selectedHabitId,
    'autoLogOnComplete': autoLog,
  });
}
