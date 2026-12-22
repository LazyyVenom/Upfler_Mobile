import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/screens/timer_screen.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_fullscreen_shell.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

import '../../auth/auth_fonts.dart';
import '../../../support/settle.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/in_memory_token_storage.dart';
import '../focus_test_support.dart';

Future<void> _pumpScreen(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  FakeClock? clock,
  double width = 900,
}) async {
  tester.view.physicalSize = Size(width, 6000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  SharedPreferences.setMockInitialValues({});
  final prefs = await tester.runAsync(SharedPreferences.getInstance);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs!),
        tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        focusNowMsProvider.overrideWithValue((clock ?? FakeClock(t0)).call),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const UiToastHost(child: TimerScreen()),
      ),
    ),
  );
  await settleWidgets(tester);
}

Map<String, dynamic> _savedSession() {
  return {
    'id': 'sess-saved',
    'kind': 'TIMER',
    'mode': 'FOCUS',
    'template_id': null,
    'planned_seconds': 1500,
    'duration_seconds': 1500,
    'started_at': DateTime.fromMillisecondsSinceEpoch(
      t0,
      isUtc: true,
    ).toIso8601String(),
    'ended_at': DateTime.fromMillisecondsSinceEpoch(
      t0 + 1500 * 1000,
      isUtc: true,
    ).toIso8601String(),
    'completed': true,
    'habit_log_id': null,
    'logged_value': null,
    'client_session_id': 'c-saved',
    'rewards': null,
  };
}

void main() {
  testWidgets('shows the large Focus title and a timer settings action', (
    tester,
  ) async {
    await tester.runAsync(loadAuthFonts);
    await _pumpScreen(tester, focusAdapter(), width: 390);

    expect(find.text('Focus'), findsOneWidget);
    final settings = find.byWidgetPredicate(
      (widget) =>
          widget is UiIconAction && widget.semanticLabel == 'Timer settings',
    );
    expect(settings, findsOneWidget);
    expect(find.byType(UiAppBar), findsOneWidget);

    await tester.tap(find.text('Stopwatch'));
    await tester.pump();
    expect(settings, findsNothing);
  });

  testWidgets('renders the timer with empty history and no routines panel', (
    tester,
  ) async {
    await _pumpScreen(tester, focusAdapter());

    expect(find.text('History'), findsOneWidget);
    expect(find.text('No saved sessions yet.'), findsOneWidget);
    expect(find.text('Focus Routines'), findsNothing);
    expect(find.text('Sessions'), findsOneWidget);
    expect(find.text('Focus time'), findsOneWidget);
    expect(find.text('0 min'), findsOneWidget);
    expect(find.text('Attach habit'), findsOneWidget);
    expect(find.text('25m'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });

  testWidgets('history lists every session kind without a filter', (
    tester,
  ) async {
    await _pumpScreen(
      tester,
      focusAdapter(
        getSessions: (_) => (
          200,
          [
            _savedSession(),
            {
              ..._savedSession(),
              'id': 'sess-watch',
              'kind': 'STOPWATCH',
              'planned_seconds': null,
              'client_session_id': 'c-watch',
            },
          ],
        ),
      ),
    );

    expect(find.text('Focus Session'), findsOneWidget);
    expect(find.text('Stopwatch Run'), findsOneWidget);
    expect(find.text('All'), findsNothing);
  });

  testWidgets('shows the load error in the history panel', (tester) async {
    await _pumpScreen(tester, focusAdapter(getSessions: (_) => (500, null)));

    expect(find.text('Failed to load sessions'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('start then pause switches the primary control', (tester) async {
    final clock = FakeClock(t0);
    await _pumpScreen(tester, focusAdapter(), clock: clock);

    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(find.text('Pause'), findsOneWidget);
    expect(find.text('25m'), findsNothing);

    clock.now = t0 + 5 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Pause'), findsNothing);
  });

  testWidgets('End appears only after pausing and confirms a partial save', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    await _pumpScreen(tester, adapter, clock: clock);

    expect(find.text('End'), findsNothing);
    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(find.text('End'), findsNothing);

    clock.now = t0 + (5 * 60 + 12) * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    await tester.tap(find.text('End'));
    await tester.pump();

    expect(find.text('Save 5m 12s as a partial session?'), findsOneWidget);
    expect(find.text('Resume'), findsNothing);
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    expect(requestsTo(adapter, 'POST', '/focus/sessions'), isEmpty);

    await tester.tap(find.text('End'));
    await tester.pump();
    await tester.tap(find.text('End session'));
    await settleWidgets(tester);

    final posts = requestsTo(adapter, 'POST', '/focus/sessions');
    expect(posts, hasLength(1));
    expect((posts.single.data as Map)['completed'], isFalse);
    expect((posts.single.data as Map)['duration_seconds'], 312);
    expect(find.text('End'), findsNothing);
    expect(find.text('Start'), findsOneWidget);
    expect(find.textContaining('Ended early'), findsOneWidget);
  });

  testWidgets('End under ten seconds offers to end without saving', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    await _pumpScreen(tester, adapter, clock: clock);

    await tester.tap(find.text('Start'));
    await tester.pump();
    clock.now = t0 + 4 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    await tester.tap(find.text('End'));
    await tester.pump();

    expect(find.text('End without saving?'), findsOneWidget);
    await tester.tap(find.text('End session'));
    await settleWidgets(tester);

    expect(requestsTo(adapter, 'POST', '/focus/sessions'), isEmpty);
    expect(find.text('Start'), findsOneWidget);
  });

  testWidgets('history marks incomplete timer sessions as ended early', (
    tester,
  ) async {
    final partial = {
      ..._savedSession(),
      'id': 'sess-partial',
      'client_session_id': 'c-partial',
      'duration_seconds': 600,
      'completed': false,
    };
    await _pumpScreen(
      tester,
      focusAdapter(sessions: [_savedSession(), partial]),
    );

    expect(find.textContaining('Ended early'), findsOneWidget);
  });

  testWidgets('stopwatch Finish lives in the card next to the controls', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    await _pumpScreen(tester, adapter, clock: clock);

    await tester.tap(find.text('Stopwatch'));
    await settleWidgets(tester);
    expect(find.text('Finish'), findsNothing);
    await tester.tap(find.text('Start'));
    await tester.pump();
    clock.now = t0 + 90 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();

    expect(find.text('Finish'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
    final card = find.ancestor(
      of: find.text('Finish'),
      matching: find.byType(FocusClockCard),
    );
    expect(
      find.descendant(of: card, matching: find.text('Resume')),
      findsOneWidget,
    );
  });

  testWidgets('a short paused stopwatch can still be reset', (tester) async {
    final clock = FakeClock(t0);
    await _pumpScreen(tester, focusAdapter(), clock: clock);

    await tester.tap(find.text('Stopwatch'));
    await settleWidgets(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();
    clock.now = t0 + 5 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();

    expect(find.text('Finish'), findsNothing);
    expect(find.text('Reset'), findsOneWidget);
  });

  testWidgets('pausing within the first second shows Resume', (tester) async {
    final clock = FakeClock(t0);
    await _pumpScreen(tester, focusAdapter(), clock: clock);

    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Start'), findsNothing);
  });

  testWidgets('a queued failure notice is shown as a toast', (tester) async {
    await _pumpScreen(tester, focusAdapter());

    final element = tester.element(find.byType(TimerScreen));
    ProviderScope.containerOf(element)
        .read(focusNoticesProvider.notifier)
        .push('Failed to save session');
    await tester.pump();

    expect(find.text('Failed to save session'), findsOneWidget);
  });

  testWidgets('deleting a history record calls the delete endpoint', (
    tester,
  ) async {
    final adapter = focusAdapter(sessions: [_savedSession()]);
    await _pumpScreen(tester, adapter);

    expect(find.text('Focus Session'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Delete record'));
    await settleWidgets(tester);

    final deletes = requestsTo(adapter, 'DELETE', '/focus/sessions/sess-saved');
    expect(deletes, hasLength(1));
    expect(deletes.single.queryParameters, {'revert_log': true});
    expect(find.text('Focus Session'), findsNothing);
    expect(find.text('No saved sessions yet.'), findsOneWidget);
  });
}
