import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/screens/pets_screen.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_primary_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_quote_card.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../auth/auth_fonts.dart';
import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import 'pets_fixtures.dart';

import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

FakeResponderAdapter _adapter({
  List<Map<String, dynamic>>? pets,
  int treats = 5,
  bool feedFails = false,
  bool visitedToday = true,
  bool interactRewarded = true,
  Map<String, dynamic>? quote,
  bool owlUnlocked = false,
}) {
  return FakeResponderAdapter((options) {
    switch ('${options.method} ${options.path}') {
      case 'GET /pets/me':
        return (
          200,
          petsMeJson(
            pets: pets,
            treats: treats,
            visitedToday: visitedToday,
            quote: quote,
          ),
        );
      case 'GET /pets/species':
        return (
          200,
          [
            petSpeciesJson(),
            petSpeciesJson(
              id: 'owl',
              name: 'Owl',
              starterAvailable: false,
              isUnlocked: owlUnlocked,
              unlockLevel: 5,
            ),
          ],
        );
      case 'POST /pets':
        return (201, petJson(id: 'pet-owl', speciesId: 'owl'));
      case 'POST /pets/pet-ember/feed':
        if (feedFails) {
          return (409, {'detail': 'No treats left'});
        }
        return (
          200,
          petActionJson(pet: petJson(vitality: 90), treats: treats - 1),
        );
      case 'POST /pets/pet-ember/interact':
        return (200, petActionJson(rewarded: interactRewarded));
      case 'POST /pets/daily-visit':
        return (200, petActionJson(rewarded: true));
    }
    return (404, {'detail': 'missing ${options.method} ${options.path}'});
  });
}

Future<void> _mount(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  double width = 800,
}) async {
  tester.view.physicalSize = Size(width, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final overrides = await tester.runAsync(
    () => testOverrides(adapter: adapter),
  );
  await tester.runAsync(() async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides!,
        child: MaterialApp(
          theme: themeFor(Brightness.light, AccentId.indigo),
          home: const UiToastHost(child: PetsScreen()),
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pump();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.runAsync(() async {
    await tester.tap(finder);
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pump();
}

Finder _primaryPet() => find.descendant(
  of: find.byType(PetPrimaryCard),
  matching: find.byType(PixelPet),
);

PetAnim _primaryAnim(WidgetTester tester) =>
    tester.widget<PixelPet>(_primaryPet()).anim;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shows the loading state before data arrives', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      return (200, options.path == '/pets/me' ? petsMeJson() : <Object>[]);
    });
    final overrides = await tester.runAsync(
      () => testOverrides(adapter: adapter),
    );
    await tester.runAsync(() async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides!,
          child: MaterialApp(
            theme: themeFor(Brightness.light, AccentId.indigo),
            home: const UiToastHost(child: PetsScreen()),
          ),
        ),
      );
    });
    await tester.pump();
    expect(find.byType(UiSkeletonBlock), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    expect(find.byType(UiSkeletonBlock), findsNothing);
  });

  testWidgets('the primary card shows the pet quote when present', (
    tester,
  ) async {
    await _mount(tester, _adapter(quote: quoteJson()));
    expect(find.text('Well begun is half done.'), findsOneWidget);
    expect(find.text('— Aristotle'), findsOneWidget);
  });

  testWidgets('renders the primary companion, roster and treats', (
    tester,
  ) async {
    await _mount(tester, _adapter());

    expect(find.text('Companions'), findsOneWidget);
    expect(find.byType(PetQuoteBubble), findsNothing);
    expect(find.text('5 Treats Available'), findsOneWidget);
    expect(find.text('Ember'), findsNWidgets(2));
    expect(find.text('Level 3'), findsNWidgets(2));
    expect(find.text('Make Primary'), findsNothing);
    expect(find.text('Owl'), findsOneWidget);
    expect(find.text('Adopt (3 Treats)'), findsOneWidget);
    expect(find.text('Reach level 5'), findsOneWidget);
    expect(find.text('TREATS & FOOD STASH'), findsOneWidget);
  });

  testWidgets('a locked species cannot be adopted', (tester) async {
    final adapter = _adapter();
    await _mount(tester, adapter);

    await _tap(tester, find.text('Adopt (3 Treats)'));

    expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
  });

  testWidgets('a level-unlocked species is adopted with treats', (
    tester,
  ) async {
    final adapter = _adapter(owlUnlocked: true);
    await _mount(tester, adapter);

    expect(find.text('Reach level 5'), findsNothing);
    await _tap(tester, find.text('Adopt (3 Treats)'));

    final adopt = adapter.requests.where(
      (r) => r.method == 'POST' && r.path == '/pets',
    );
    expect(adopt, hasLength(1));
    expect(adopt.single.data, {'species_id': 'owl'});
  });

  testWidgets('an unlocked species needs enough treats to adopt', (
    tester,
  ) async {
    final adapter = _adapter(owlUnlocked: true, treats: 2);
    await _mount(tester, adapter);

    await _tap(tester, find.text('Adopt (3 Treats)'));

    expect(
      adapter.requests.where((r) => r.method == 'POST' && r.path == '/pets'),
      isEmpty,
    );
  });

  testWidgets('feed calls the feed endpoint and shows the pet XP toast', (
    tester,
  ) async {
    final adapter = _adapter();
    await _mount(tester, adapter);

    await _tap(tester, find.text('Feed Treat (5 available)'));

    final post = adapter.requests.where((r) => r.method == 'POST');
    expect(post.map((r) => r.path), contains('/pets/pet-ember/feed'));
    expect(find.text('+50 Pet XP'), findsOneWidget);
    expect(_primaryAnim(tester), PetAnim.eating);
  });

  testWidgets('patting the primary pet plays the happy animation', (
    tester,
  ) async {
    await _mount(tester, _adapter());
    expect(_primaryAnim(tester), isNot(PetAnim.happy));

    await _tap(tester, _primaryPet());

    expect(_primaryAnim(tester), PetAnim.happy);
  });

  testWidgets('a pat during the bond cooldown plays no animation', (
    tester,
  ) async {
    await _mount(tester, _adapter(interactRewarded: false));
    final resting = _primaryAnim(tester);

    await _tap(tester, _primaryPet());

    expect(find.text('Resting, try again later'), findsOneWidget);
    expect(_primaryAnim(tester), resting);
    expect(resting, isNot(PetAnim.happy));
  });

  testWidgets('the daily visit reward plays the happy animation', (
    tester,
  ) async {
    await _mount(tester, _adapter(visitedToday: false));

    expect(_primaryAnim(tester), PetAnim.happy);
  });

  testWidgets('a one-shot animation returns to idle after it finishes', (
    tester,
  ) async {
    await _mount(tester, _adapter());
    final resting = _primaryAnim(tester);
    await _tap(tester, _primaryPet());
    expect(_primaryAnim(tester), PetAnim.happy);

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 2100)),
    );
    await tester.pump();

    expect(resting, PetAnim.sleeping);
    expect(_primaryAnim(tester), PetAnim.sleeping);
  });

  testWidgets('a failed feed shows the API error as a toast', (tester) async {
    await _mount(tester, _adapter(feedFails: true));

    await _tap(tester, find.text('Feed Treat (5 available)'));

    expect(find.text('No treats left'), findsOneWidget);
  });

  testWidgets('empty roster shows the retry state', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      return (
        200,
        options.path == '/pets/me' ? petsMeJson(pets: []) : <Object>[],
      );
    });
    await _mount(tester, adapter);

    expect(find.text('No companions yet'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('a failed load shows the error with retry', (tester) async {
    final adapter = FakeResponderAdapter(
      (options) => (500, {'detail': 'Sanctuary offline'}),
    );
    await _mount(tester, adapter);

    expect(find.text('Sanctuary offline'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
  testWidgets('pets header actions wrap below the title at phone width', (
    tester,
  ) async {
    await tester.runAsync(loadAuthFonts);
    await _mount(tester, _adapter(), width: 390);

    final title = find.text('Companions');
    final treats = find.text('5 Treats Available');
    expect(title, findsOneWidget);
    expect(treats, findsOneWidget);
    expect(
      tester.getTopLeft(treats).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(title).dy),
    );
    expect(
      tester.renderObject<RenderParagraph>(title).didExceedMaxLines,
      isFalse,
    );
  });
}
