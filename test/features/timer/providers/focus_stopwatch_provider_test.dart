import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';

import '../../../support/settle.dart';
import '../focus_test_support.dart';

void main() {
  ensureBinding();

  test(
    'start, pause and resume accumulate elapsed time from timestamps',
    () async {
      final clock = FakeClock(t0);
      final c = await focusContainer(adapter: focusAdapter(), clock: clock);
      final stopwatch = c.read(focusStopwatchProvider.notifier);

      stopwatch.start();
      clock.now = t0 + 61 * 1000;
      stopwatch.pause();
      var state = c.read(focusStopwatchProvider);
      expect(state.elapsedMs, 61000);
      expect(state.elapsedSeconds, 61);
      expect(state.isRunning, isFalse);

      clock.now = t0 + 1000 * 1000;
      stopwatch.start();
      clock.now = t0 + 1010 * 1000;
      stopwatch.tick();
      state = c.read(focusStopwatchProvider);
      expect(state.elapsedSeconds, 71);
      stopwatch.pause();
      expect(c.read(focusStopwatchProvider).elapsedMs, 71000);
    },
  );

  test(
    'reset saves a run of at least ten seconds with the stable client id',
    () async {
      final clock = FakeClock(t0);
      final adapter = focusAdapter();
      final c = await focusContainer(adapter: adapter, clock: clock);
      final stopwatch = c.read(focusStopwatchProvider.notifier);

      stopwatch.start();
      final clientSessionId = c.read(focusStopwatchProvider).clientSessionId!;
      clock.now = t0 + 71 * 1000;
      stopwatch.pause();
      stopwatch.reset();
      await settleAsync();

      final posts = requestsTo(adapter, 'POST', '/focus/sessions');
      expect(posts, hasLength(1));
      expect(posts.single.data, {
        'kind': 'STOPWATCH',
        'mode': 'FOCUS',
        'template_id': null,
        'planned_seconds': null,
        'duration_seconds': 71,
        'started_at': DateTime.fromMillisecondsSinceEpoch(
          t0,
          isUtc: true,
        ).toIso8601String(),
        'ended_at': DateTime.fromMillisecondsSinceEpoch(
          t0 + 71 * 1000,
          isUtc: true,
        ).toIso8601String(),
        'completed': true,
        'log_to_habit': false,
        'client_session_id': clientSessionId,
      });

      final state = c.read(focusStopwatchProvider);
      expect(state.elapsedMs, 0);
      expect(state.clientSessionId, isNull);
      expect(
        c.read(focusLocalStoreProvider).readStopwatch()?.clientSessionId,
        isNull,
      );
    },
  );

  test(
    'runs shorter than ten seconds are discarded without a request',
    () async {
      final clock = FakeClock(t0);
      final adapter = focusAdapter();
      final c = await focusContainer(adapter: adapter, clock: clock);
      final stopwatch = c.read(focusStopwatchProvider.notifier);

      stopwatch.start();
      clock.now = t0 + 5 * 1000;
      stopwatch.pause();
      stopwatch.reset();
      await settleAsync();

      expect(requestsTo(adapter, 'POST', '/focus/sessions'), isEmpty);
      expect(c.read(focusStopwatchProvider).elapsedMs, 0);
    },
  );

  test(
    'log and reset posts the attached habit once the habit is loaded',
    () async {
      final clock = FakeClock(t0);
      final adapter = focusAdapter(habits: [habitJson()]);
      final c = await focusContainer(adapter: adapter, clock: clock);
      await c.read(focusHabitsProvider.future);
      final stopwatch = c.read(focusStopwatchProvider.notifier);

      stopwatch.selectHabit(habitTemplateId);
      stopwatch.start();
      clock.now = t0 + 90 * 1000;
      stopwatch.pause();
      await stopwatch.logAndReset();

      final posts = requestsTo(adapter, 'POST', '/focus/sessions');
      expect(posts, hasLength(1));
      final body = posts.single.data as Map;
      expect(body['template_id'], habitTemplateId);
      expect(body['log_to_habit'], isTrue);
      expect(body['duration_seconds'], 90);
      expect(c.read(focusStopwatchProvider).elapsedMs, 0);
      await settleAsync();
    },
  );

  test('a paused run survives a restart from the stored snapshot', () async {
    final clock = FakeClock(t0);
    final c = await focusContainer(
      adapter: focusAdapter(),
      clock: clock,
      storedValues: {
        focusStopwatchStorageKey: encodeJson({
          'elapsedMs': 125000,
          'isRunning': false,
          'startTime': null,
          'pausedAt': t0,
          'selectedHabitId': null,
          'clientSessionId': 'sw-restart',
        }),
      },
    );
    final state = c.read(focusStopwatchProvider);
    expect(state.elapsedSeconds, 125);
    expect(state.clientSessionId, 'sw-restart');
  });
}
