import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';

import '../../../support/settle.dart';
import '../focus_test_support.dart';

FocusSessionCreate _body(String clientSessionId) {
  return FocusSessionCreate(
    kind: FocusKind.stopwatch,
    durationSeconds: 30,
    startedAt: DateTime.fromMillisecondsSinceEpoch(t0, isUtc: true),
    endedAt: DateTime.fromMillisecondsSinceEpoch(t0 + 30 * 1000, isUtc: true),
    clientSessionId: clientSessionId,
  );
}

void main() {
  ensureBinding();

  test('fetchStats requests only today', () async {
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: FakeClock(t0));

    await c.read(focusSessionsProvider.notifier).fetchStats();

    final request = adapter.requests.singleWhere(
      (r) => r.path == '/focus/stats',
    );
    expect(
      request.queryParameters['from_date'],
      request.queryParameters['to_date'],
    );
  });

  test('queued sessions of another account are not loaded', () async {
    final c = await focusContainer(
      adapter: focusAdapter(),
      clock: FakeClock(t0),
      storedValues: {
        focusPendingStorageKeyFor('someone-else'): encodeJson([
          {
            'kind': 'STOPWATCH',
            'mode': 'FOCUS',
            'duration_seconds': 30,
            'started_at': DateTime.fromMillisecondsSinceEpoch(
              t0,
              isUtc: true,
            ).toIso8601String(),
            'ended_at': DateTime.fromMillisecondsSinceEpoch(
              t0 + 30 * 1000,
              isUtc: true,
            ).toIso8601String(),
            'completed': true,
            'log_to_habit': false,
            'client_session_id': 'other-account',
          },
        ]),
      },
    );
    expect(c.read(focusSessionsProvider).pending, isEmpty);
  });

  test('a queued session survives a restart and drains on retry', () async {
    final clock = FakeClock(t0);
    final failing = focusAdapter(postSession: (_) => (503, {'detail': 'down'}));
    final first = await focusContainer(adapter: failing, clock: clock);
    final failed = await first
        .read(focusSessionsProvider.notifier)
        .recordSession(_body('queued-1'));

    expect(failed, isNull);
    expect(
      first.read(focusNoticesProvider).map((n) => n.text),
      contains('Failed to save session'),
    );

    final working = focusAdapter();
    final second = await focusContainer(
      adapter: working,
      clock: clock,
      storedValues: await focusStoredValues(),
    );
    expect(
      second.read(focusSessionsProvider).pending.map((p) => p.clientSessionId),
      ['queued-1'],
    );

    await second.read(focusSessionsProvider.notifier).retryPending();
    await settleAsync();

    expect(second.read(focusSessionsProvider).pending, isEmpty);
    expect(
      requestsTo(
        working,
        'POST',
        '/focus/sessions',
      ).map((r) => (r.data as Map)['client_session_id']),
      ['queued-1'],
    );
  });

  test('expired queue entries are dropped on load', () async {
    final clock = FakeClock(t0 + 49 * 3600 * 1000);
    final c = await focusContainer(
      adapter: focusAdapter(),
      clock: clock,
      storedValues: {
        focusPendingStorageKeyFor(focusTestUsername): encodeJson([
          {
            'kind': 'STOPWATCH',
            'mode': 'FOCUS',
            'duration_seconds': 30,
            'started_at': DateTime.fromMillisecondsSinceEpoch(
              t0,
              isUtc: true,
            ).toIso8601String(),
            'ended_at': DateTime.fromMillisecondsSinceEpoch(
              t0 + 30 * 1000,
              isUtc: true,
            ).toIso8601String(),
            'completed': true,
            'log_to_habit': false,
            'client_session_id': 'too-old',
          },
        ]),
      },
    );
    expect(c.read(focusSessionsProvider).pending, isEmpty);
  });

  test(
    'a chest reward announces the chest and refetches the treasure',
    () async {
      final adapter = focusAdapter(
        postSession: (options) {
          final body = Map<String, dynamic>.from(options.data as Map);
          return (
            201,
            {
              ...sessionFromRequest(body),
              'rewards': {
                'xp': 0,
                'treats': 0,
                'pet_xp': 0,
                'chest_tier': 'GOLD',
                'leveled_up': false,
                'new_level': null,
              },
            },
          );
        },
      );
      final c = await focusContainer(adapter: adapter, clock: FakeClock(t0));
      await c.read(treasureProvider.notifier).fetchTreasure();
      await c
          .read(focusSessionsProvider.notifier)
          .recordSession(_body('chest-1'));
      await settleAsync();

      expect(
        c.read(focusNoticesProvider).map((n) => n.rewards?.chestTier),
        contains('GOLD'),
      );
      expect(requestsTo(adapter, 'GET', '/treasure/me'), hasLength(2));
    },
  );

  test('deleting a session removes it from history', () async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    final c = await focusContainer(adapter: adapter, clock: clock);
    final notifier = c.read(focusSessionsProvider.notifier);
    await notifier.fetchSettings();

    final created = await notifier.recordSession(_body('keep-me'));
    expect(created, isNotNull);
    expect(c.read(focusSessionsProvider).sessions.map((s) => s.id), ['sess-1']);

    await notifier.deleteSession('sess-1');

    expect(c.read(focusSessionsProvider).sessions, isEmpty);
    final deletes = requestsTo(adapter, 'DELETE', '/focus/sessions/sess-1');
    expect(deletes, hasLength(1));
    expect(deletes.single.queryParameters, {'revert_log': true});
  });
}
