import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/screens/timer_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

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
  testWidgets('timer settings is an icon-only button at phone width', (
    tester,
  ) async {
    await tester.runAsync(loadAuthFonts);
    await _pumpScreen(tester, focusAdapter(), width: 390);

    final settings = find.byWidgetPredicate(
      (widget) =>
          widget is UiButton && widget.semanticLabel == 'Timer settings',
    );
    expect(settings, findsOneWidget);
    final size = tester.getSize(settings);
    expect(size.width, lessThan(60));
    expect(size.height, lessThan(60));
  });

  testWidgets('Focus & Flow lines up with the mode toggle at phone width', (
    tester,
  ) async {
    await tester.runAsync(loadAuthFonts);
    await _pumpScreen(tester, focusAdapter(), width: 390);

    expect(
      tester.getCenter(find.text('Focus & Flow')).dy,
      closeTo(tester.getCenter(find.byType(UiTabs).first).dy, 2),
    );
  });

  testWidgets('renders the timer with empty history and routines panels', (
    tester,
  ) async {
    await _pumpScreen(tester, focusAdapter());

    expect(find.text('Session History'), findsOneWidget);
    expect(find.text('No saved sessions yet.'), findsOneWidget);
    expect(find.text('Focus Routines'), findsOneWidget);
    expect(find.text('No time-based habits detected.'), findsOneWidget);
    expect(find.text('Focus Time'), findsOneWidget);
    expect(find.text('Focus & Flow'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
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

    clock.now = t0 + 5 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Pause'), findsNothing);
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
