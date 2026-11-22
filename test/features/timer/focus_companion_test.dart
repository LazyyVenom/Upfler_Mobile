import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/timer/models/session_celebration.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/features/timer/screens/timer_screen.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_celebration_card.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/in_memory_token_storage.dart';
import '../../support/settle.dart';
import '../pets/pets_fixtures.dart';
import 'focus_test_support.dart';

Finder _pet(PetMood mood) =>
    find.byWidgetPredicate((w) => w is PixelPet && w.mood == mood);

Future<ProviderContainer> _pump(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  required Widget child,
  FakeClock? clock,
}) async {
  tester.view.physicalSize = const Size(900, 6000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  SharedPreferences.setMockInitialValues({});
  final prefs = await tester.runAsync(SharedPreferences.getInstance);
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs!),
      tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
      dioProvider.overrideWithValue(buildFakeDio(adapter)),
      focusNowMsProvider.overrideWithValue((clock ?? FakeClock(t0)).call),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: UiToastHost(child: child),
      ),
    ),
  );
  await settleWidgets(tester);
  return container;
}

void main() {
  testWidgets('the primary pet rests under the timer while it runs', (
    tester,
  ) async {
    final clock = FakeClock(t0);
    await _pump(
      tester,
      focusAdapter(petsMe: petsMeJson()),
      child: const TimerScreen(),
      clock: clock,
    );

    expect(_pet(PetMood.content), findsOneWidget);
    expect(find.text('Ember is ready when you are'), findsOneWidget);

    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(_pet(PetMood.sleepy), findsOneWidget);
    expect(_pet(PetMood.content), findsNothing);
    expect(find.text('Ember is resting while you focus'), findsOneWidget);

    clock.now = t0 + 5 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(_pet(PetMood.content), findsOneWidget);
  });

  testWidgets('the pet stays content while a break runs', (tester) async {
    final clock = FakeClock(t0);
    final container = await _pump(
      tester,
      focusAdapter(petsMe: petsMeJson()),
      child: const TimerScreen(),
      clock: clock,
    );

    await tester.tap(find.text('Start'));
    await tester.pump();
    clock.now = t0 + 26 * 60 * 1000;
    container.read(focusTimerProvider.notifier).tick();
    await settleWidgets(tester);

    await tester.tap(find.text('Start Break'));
    await tester.pump();
    expect(container.read(focusTimerProvider).isRunning, isTrue);
    expect(_pet(PetMood.content), findsOneWidget);
    expect(_pet(PetMood.sleepy), findsNothing);

    clock.now = t0 + 27 * 60 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
  });

  testWidgets('the pet sits under the stopwatch too', (tester) async {
    final clock = FakeClock(t0);
    await _pump(
      tester,
      focusAdapter(petsMe: petsMeJson()),
      child: const TimerScreen(),
      clock: clock,
    );

    await tester.tap(find.text('Stopwatch'));
    await settleWidgets(tester);
    expect(_pet(PetMood.content), findsOneWidget);

    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(_pet(PetMood.sleepy), findsOneWidget);

    clock.now = t0 + 5 * 1000;
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(_pet(PetMood.content), findsOneWidget);
  });

  testWidgets('no pet is shown when none are loaded', (tester) async {
    await _pump(tester, focusAdapter(), child: const TimerScreen());

    expect(find.byType(PixelPet), findsNothing);
  });

  testWidgets('the celebration card shows an ecstatic pet', (tester) async {
    const celebration = SessionCelebration(
      habitName: 'Deep work',
      formattedAmount: '25 min',
      rewards: RewardSummary(xp: 10, treats: 0, petXp: 5),
    );
    final container = await _pump(
      tester,
      focusAdapter(petsMe: petsMeJson()),
      child: Material(
        child: FocusCelebrationCard(celebration: celebration, onDismiss: () {}),
      ),
    );
    expect(find.byType(PixelPet), findsNothing);

    await tester.runAsync(container.read(petsProvider.notifier).fetchPets);
    await tester.pump();

    expect(_pet(PetMood.ecstatic), findsOneWidget);
    expect(find.text('Session Completed'), findsOneWidget);
  });
}
