import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pet_reaction_provider.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_quote_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/settle.dart';
import '../auth/auth_fonts.dart';
import 'pets_fixtures.dart';

FakeResponderAdapter _adapter({
  int status = 200,
  Object? body,
  Object? Function(int call)? bodyFor,
  Map<String, dynamic>? petsMe,
}) {
  var calls = 0;
  return FakeResponderAdapter((options) {
    if (options.method == 'GET' && options.path == '/pets/quote') {
      calls++;
      return (status, bodyFor?.call(calls) ?? body ?? petQuoteJson());
    }
    if (options.method == 'GET' &&
        options.path == '/pets/me' &&
        petsMe != null) {
      return (200, petsMe);
    }
    return (404, {'detail': 'missing ${options.path}'});
  });
}

Future<SharedPreferences> _prefs([Map<String, Object> values = const {}]) {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

Future<ProviderContainer> _mount(
  WidgetTester tester,
  FakeResponderAdapter adapter,
  SharedPreferences prefs, {
  DateTime Function()? clock,
}) async {
  tester.view.physicalSize = const Size(402, 874);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const Scaffold(body: Column(children: [PetQuoteCard()])),
      ),
      GoRoute(
        path: '/you/settings/pets',
        builder: (context, state) => const Text('Pets page'),
      ),
    ],
  );
  addTearDown(router.dispose);
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      dioProvider.overrideWithValue(buildFakeDio(adapter)),
      currentUsernameProvider.overrideWithValue('anubhav'),
      profileTimeZoneProvider.overrideWithValue('UTC'),
      clockProvider.overrideWithValue(
        clock ?? () => DateTime.utc(2026, 11, 22, 12),
      ),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: router,
      ),
    ),
  );
  await settleWidgets(tester);
  return container;
}

double _hopOffset(WidgetTester tester) {
  final transform = tester.widget<Transform>(
    find.byKey(const Key('pet-quote-hop')),
  );
  return transform.transform.getTranslation().y;
}

void main() {
  useAuthFonts();

  testWidgets('renders the quote with its author next to the pet', (
    tester,
  ) async {
    final prefs = await tester.runAsync(_prefs);
    await _mount(tester, _adapter(), prefs!);

    expect(find.text('Well begun is half done.'), findsOneWidget);
    expect(find.text('— Aristotle'), findsOneWidget);
    expect(find.byType(PixelPet), findsOneWidget);
    expect(find.byKey(const Key('pet-quote-collapsed')), findsNothing);
  });

  testWidgets('omits the author line when the quote has none', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    await _mount(
      tester,
      _adapter(body: petQuoteJson(quote: quoteJson(author: null))),
      prefs!,
    );

    expect(find.text('Well begun is half done.'), findsOneWidget);
    expect(find.textContaining('—'), findsNothing);
  });

  testWidgets('dismiss collapses the card and it stays collapsed today', (
    tester,
  ) async {
    final prefs = await tester.runAsync(_prefs);
    await _mount(tester, _adapter(), prefs!);

    await tester.tap(find.byKey(const Key('pet-quote-dismiss')));
    await tester.pump();

    expect(find.byKey(const Key('pet-quote-collapsed')), findsOneWidget);
    expect(find.text('— Aristotle'), findsNothing);
    expect(prefs.getBool('pet_quote_collapsed_2026-11-22'), isTrue);

    await tester.pumpWidget(const SizedBox());
    await _mount(tester, _adapter(), prefs);

    expect(find.byKey(const Key('pet-quote-collapsed')), findsOneWidget);
    expect(find.byKey(const Key('pet-quote-dismiss')), findsNothing);
  });

  testWidgets('a collapse from another day does not apply today', (
    tester,
  ) async {
    final prefs = await tester.runAsync(
      () => _prefs({'pet_quote_collapsed_2026-11-21': true}),
    );
    await _mount(tester, _adapter(), prefs!);

    expect(find.byKey(const Key('pet-quote-collapsed')), findsNothing);
    expect(find.text('— Aristotle'), findsOneWidget);
  });

  testWidgets('hides entirely when the quote request fails', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    await _mount(tester, _adapter(status: 500, body: {}), prefs!);

    expect(find.byType(PixelPet), findsNothing);
    expect(find.text('Well begun is half done.'), findsNothing);
  });

  testWidgets('hides entirely when there is no quote', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    await _mount(
      tester,
      _adapter(body: petQuoteJson(withQuote: false)),
      prefs!,
    );

    expect(find.byType(PixelPet), findsNothing);
  });

  testWidgets('the pet hops when a reaction is triggered', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    final container = await _mount(tester, _adapter(), prefs!);

    expect(_hopOffset(tester), 0);

    container.read(petReactionProvider.notifier).react();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(_hopOffset(tester), lessThan(0));

    await tester.pump(const Duration(milliseconds: 400));
    expect(_hopOffset(tester), 0);
  });

  testWidgets('tapping the card opens the pets page', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    await _mount(tester, _adapter(), prefs!);

    await tester.tap(find.text('Well begun is half done.'));
    await tester.pumpAndSettle();

    expect(find.text('Pets page'), findsOneWidget);
  });

  int quoteRequests(FakeResponderAdapter adapter) =>
      adapter.requests.where((r) => r.path == '/pets/quote').length;

  testWidgets('resuming on a new day fetches a fresh quote', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    var now = DateTime.utc(2026, 11, 22, 12);
    final adapter = _adapter(
      bodyFor: (call) => call == 1
          ? petQuoteJson()
          : petQuoteJson(
              quote: quoteJson(id: 'q2', text: 'Fresh day.'),
            ),
    );
    await _mount(tester, adapter, prefs!, clock: () => now);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settleWidgets(tester);
    expect(quoteRequests(adapter), 1);
    expect(find.text('Well begun is half done.'), findsOneWidget);

    now = DateTime.utc(2026, 11, 23, 9);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settleWidgets(tester);

    expect(quoteRequests(adapter), 2);
    expect(find.text('Fresh day.'), findsOneWidget);
  });

  testWidgets('a failed fetch recovers when the quote is refreshed', (
    tester,
  ) async {
    final prefs = await tester.runAsync(_prefs);
    var fail = true;
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/pets/quote') {
        return fail ? (500, <String, Object?>{}) : (200, petQuoteJson());
      }
      return (404, <String, Object?>{});
    });
    final container = await _mount(tester, adapter, prefs!);
    expect(find.byType(PixelPet), findsNothing);

    fail = false;
    container.invalidate(petQuoteProvider);
    await settleWidgets(tester);

    expect(find.text('Well begun is half done.'), findsOneWidget);
  });

  testWidgets('loads pets so the pet shows its real mood', (tester) async {
    final prefs = await tester.runAsync(_prefs);
    final adapter = _adapter(petsMe: petsMeJson());
    await _mount(tester, adapter, prefs!);

    expect(adapter.requests.where((r) => r.path == '/pets/me'), hasLength(1));
    final pet = tester.widget<PixelPet>(find.byType(PixelPet));
    expect(pet.mood, PetMood.sleepy);
  });
}
