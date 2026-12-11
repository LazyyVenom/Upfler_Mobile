import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_wakelock_provider.dart';
import 'package:upfler_mobile/features/timer/screens/focus_fullscreen_screen.dart';
import 'package:upfler_mobile/features/timer/screens/timer_screen.dart';
import 'package:upfler_mobile/features/timer/timer_routes.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_fullscreen_shell.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_pet.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/in_memory_token_storage.dart';
import '../../support/settle.dart';
import '../pets/pets_fixtures.dart';
import 'focus_test_support.dart';

class _FakeWakelock extends FocusWakelock {
  final calls = <bool>[];

  @override
  Future<void> keepAwake(bool enabled) async => calls.add(enabled);
}

final _exit = find.byKey(const Key('focus-exit'));
final _expand = find.byKey(const Key('focus-expand'));

Future<({_FakeWakelock wakelock, List<String> uiModes})> _pump(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  required FakeClock clock,
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final uiModes = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'SystemChrome.setEnabledSystemUIMode') {
        uiModes.add(call.arguments as String);
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  SharedPreferences.setMockInitialValues({});
  final prefs = await tester.runAsync(SharedPreferences.getInstance);
  final wakelock = _FakeWakelock();
  final router = GoRouter(
    initialLocation: focusPath,
    routes: [
      nativeRoute(
        path: focusPath,
        builder: (context, state) => const UiToastHost(child: TimerScreen()),
      ),
      ...focusRoutes,
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs!),
        tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        focusNowMsProvider.overrideWithValue(clock.call),
        focusWakelockProvider.overrideWithValue(wakelock),
      ],
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: router,
      ),
    ),
  );
  await settleWidgets(tester);
  return (wakelock: wakelock, uiModes: uiModes);
}

Future<void> _openFullscreen(WidgetTester tester) async {
  await tester.tap(_expand);
  await settleWidgets(tester);
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  testWidgets('the timer expands to full screen and exits back', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    final env = await _pump(
      tester,
      focusAdapter(petsMe: petsMeJson()),
      clock: clock,
    );

    await _openFullscreen(tester);
    expect(find.byType(TimerFullscreenScreen), findsOneWidget);
    expect(find.text('FOCUS'), findsOneWidget);
    expect(find.byType(UiProgressCapsule), findsOneWidget);
    expect(find.byType(PixelPet), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
    expect(env.uiModes, ['SystemUiMode.immersiveSticky']);
    expect(tester.takeException(), isNull);

    await tester.tap(_exit);
    await settleWidgets(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(TimerFullscreenScreen), findsNothing);
    expect(find.byType(TimerScreen), findsOneWidget);
    expect(env.uiModes, [
      'SystemUiMode.immersiveSticky',
      'SystemUiMode.edgeToEdge',
    ]);
  });

  testWidgets('the screen stays awake only while running in full screen', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    final env = await _pump(tester, focusAdapter(), clock: clock);

    await _openFullscreen(tester);
    expect(env.wakelock.calls, isEmpty);

    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(env.wakelock.calls, [true]);

    clock.now = t0 + 30 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(env.wakelock.calls, [true, false]);

    await tester.tap(find.text('Resume'));
    await tester.pump();
    expect(env.wakelock.calls, [true, false, true]);

    await tester.tap(_exit);
    await settleWidgets(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(env.wakelock.calls, [true, false, true, false]);
    await tester.tap(find.text('Pause'));
    await tester.pump();
  });

  testWidgets('full-screen End confirms and saves a partial session', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    await _pump(tester, adapter, clock: clock);
    await _openFullscreen(tester);

    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(find.text('End'), findsNothing);
    clock.now = t0 + 90 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    await tester.tap(find.text('End'));
    await tester.pump();
    expect(find.text('Save 1m 30s as a partial session?'), findsOneWidget);
    await tester.tap(find.text('End session'));
    await settleWidgets(tester);

    final posts = requestsTo(adapter, 'POST', '/focus/sessions');
    expect(posts, hasLength(1));
    expect((posts.single.data as Map)['completed'], isFalse);
    expect(find.text('Start'), findsOneWidget);
    expect(find.byType(TimerFullscreenScreen), findsOneWidget);
  });

  testWidgets('the stopwatch full screen ends with a confirm', (tester) async {
    final clock = FakeClock(t0);
    final adapter = focusAdapter();
    await _pump(tester, adapter, clock: clock);

    await tester.tap(find.text('Stopwatch'));
    await settleWidgets(tester);
    await tester.pump(const Duration(seconds: 1));
    await _openFullscreen(tester);
    expect(find.byType(StopwatchFullscreenScreen), findsOneWidget);
    expect(find.text('STOPWATCH'), findsOneWidget);
    expect(find.byType(UiProgressCapsule), findsNothing);
    expect(find.byType(PixelPet), findsNothing);

    await tester.tap(find.text('Start'));
    await tester.pump();
    clock.now = t0 + 75 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Reset'), findsNothing);
    await tester.tap(find.text('End'));
    await tester.pump();
    expect(find.text('Save 1m 15s to history?'), findsOneWidget);
    await tester.tap(find.text('End session'));
    await settleWidgets(tester);

    final posts = requestsTo(adapter, 'POST', '/focus/sessions');
    expect(posts, hasLength(1));
    expect((posts.single.data as Map)['kind'], 'STOPWATCH');
    expect((posts.single.data as Map)['duration_seconds'], 75);
  });

  testWidgets('the header hides a habit name that repeats the title', (
    tester,
  ) async {
    Future<void> show(String? subtitle) => tester.pumpWidget(
      ProviderScope(
        overrides: [focusWakelockProvider.overrideWithValue(_FakeWakelock())],
        child: MaterialApp(
          theme: themeFor(Brightness.light, AccentId.indigo),
          home: FocusFullscreenShell(
            title: 'Focus',
            subtitle: subtitle,
            status: FocusPetStatus.idle,
            clockSeconds: 1500,
            controls: const SizedBox.shrink(),
          ),
        ),
      ),
    );

    await show(' focus ');
    expect(find.text('FOCUS'), findsOneWidget);
    expect(find.text('focus'), findsNothing);
    expect(find.text(' focus '), findsNothing);

    await show('Deep work');
    expect(find.text('Deep work'), findsOneWidget);
  });

  testWidgets('full screen lays out side by side in landscape', (tester) async {
    final clock = FakeClock(t0);
    await _pump(
      tester,
      focusAdapter(petsMe: petsMeJson()),
      clock: clock,
      size: const Size(844, 390),
    );
    await _openFullscreen(tester);

    expect(tester.takeException(), isNull);
    final pet = tester.getCenter(find.byType(PixelPet));
    final clockCenter = tester.getCenter(find.byType(UiProgressCapsule));
    expect(pet.dx, lessThan(clockCenter.dx));
    expect(find.byType(FocusFullscreenShell), findsOneWidget);
  });
}
