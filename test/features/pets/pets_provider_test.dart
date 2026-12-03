import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';

import '../../support/fake_analytics.dart';
import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import 'pets_fixtures.dart';

Future<ProviderContainer> _container(
  FakeResponderAdapter adapter, {
  FakeAnalytics? analytics,
}) async {
  final container = ProviderContainer(
    overrides: [
      ...await testOverrides(adapter: adapter),
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('fetchPets loads pets, treats and visit flag', () async {
    final adapter = FakeResponderAdapter.json(
      petsMeJson(
        pets: [
          petJson(id: 'a', isPrimary: true),
          petJson(
            id: 'b',
            speciesId: 'owl',
            nickname: 'Hoot',
            isPrimary: false,
          ),
        ],
        treats: 7,
        visitedToday: false,
      ),
    );
    final container = await _container(adapter);

    await container.read(petsProvider.notifier).fetchPets();

    final state = container.read(petsProvider);
    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/pets/me');
    expect(state.pets, hasLength(2));
    expect(state.primary?.id, 'a');
    expect(state.treats, 7);
    expect(state.visitedToday, isFalse);
    expect(state.loading, isFalse);
    expect(state.error, isNull);
  });

  test('fetchPets surfaces the API detail as the error message', () async {
    final adapter = FakeResponderAdapter(
      (_) => (500, {'detail': 'Sanctuary is closed'}),
    );
    final container = await _container(adapter);

    await container.read(petsProvider.notifier).fetchPets();

    expect(container.read(petsProvider).error, 'Sanctuary is closed');
    expect(container.read(petsProvider).loading, isFalse);
  });

  test(
    'feed posts to the pet and applies the returned treats and pet',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.path == '/pets/me') {
          return (200, petsMeJson(treats: 5));
        }
        if (options.path == '/pets/pet-ember/feed') {
          return (
            200,
            petActionJson(pet: petJson(vitality: 90, xp: 90), treats: 4),
          );
        }
        return (404, {'detail': 'missing'});
      });
      final container = await _container(adapter);
      final notifier = container.read(petsProvider.notifier);
      await notifier.fetchPets();

      final action = await notifier.feed('pet-ember');

      expect(action?.treats, 4);
      expect(action?.rewarded, isTrue);
      expect(action?.leveledUp, isFalse);
      expect(action?.pet.vitality, 90);
      expect(adapter.requests.last.method, 'POST');
      final state = container.read(petsProvider);
      expect(state.treats, 4);
      expect(state.primary?.vitality, 90);
    },
  );

  test(
    'daily visit records once and is skipped when already visited',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.path == '/pets/me') {
          return (200, petsMeJson(visitedToday: false));
        }
        if (options.path == '/pets/daily-visit') {
          return (200, petActionJson(rewarded: true));
        }
        return (404, {'detail': 'missing'});
      });
      final container = await _container(adapter);
      final notifier = container.read(petsProvider.notifier);
      await notifier.fetchPets();

      final first = await notifier.recordDailyVisit();
      final second = await notifier.recordDailyVisit();

      expect(first?.rewarded, isTrue);
      expect(second, isNull);
      expect(container.read(petsProvider).visitedToday, isTrue);
      expect(
        adapter.requests.where((r) => r.path == '/pets/daily-visit'),
        hasLength(1),
      );
    },
  );

  test(
    'interact returns the action and keeps the previous pet on failure',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.path == '/pets/me') {
          return (200, petsMeJson());
        }
        return (409, {'detail': 'Cooldown active'});
      });
      final container = await _container(adapter);
      final notifier = container.read(petsProvider.notifier);
      await notifier.fetchPets();

      final action = await notifier.interact('pet-ember');

      expect(action, isNull);
      expect(container.read(petsProvider).error, 'Cooldown active');
      expect(container.read(petsProvider).primary?.bondPoints, 10);
    },
  );

  test('setPrimary moves the primary flag to the chosen pet', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/pets/me') {
        return (
          200,
          petsMeJson(
            pets: [
              petJson(id: 'a', isPrimary: true),
              petJson(
                id: 'b',
                speciesId: 'owl',
                nickname: 'Hoot',
                isPrimary: false,
              ),
            ],
          ),
        );
      }
      if (options.path == '/pets/b/primary') {
        return (
          200,
          petJson(id: 'b', speciesId: 'owl', nickname: 'Hoot', isPrimary: true),
        );
      }
      return (404, {'detail': 'missing'});
    });
    final container = await _container(adapter);
    final notifier = container.read(petsProvider.notifier);
    await notifier.fetchPets();

    expect(await notifier.setPrimary('b'), isTrue);

    final state = container.read(petsProvider);
    expect(state.primary?.id, 'b');
    expect(state.pets.where((p) => p.isPrimary), hasLength(1));
  });

  test('rename patches the nickname', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/pets/me') {
        return (200, petsMeJson());
      }
      return (200, petJson(nickname: 'Blaze'));
    });
    final container = await _container(adapter);
    final notifier = container.read(petsProvider.notifier);
    await notifier.fetchPets();

    expect(await notifier.rename('pet-ember', 'Blaze'), isTrue);

    final patch = adapter.requests.last;
    expect(patch.method, 'PATCH');
    expect(patch.path, '/pets/pet-ember');
    expect(patch.data, {'nickname': 'Blaze'});
    expect(container.read(petsProvider).primary?.nickname, 'Blaze');
  });

  test(
    'adopt with treats posts the species and refreshes the roster',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.path == '/pets' && options.method == 'POST') {
          return (
            200,
            petJson(
              id: 'new',
              speciesId: 'owl',
              nickname: 'Owl',
              isPrimary: false,
            ),
          );
        }
        if (options.path == '/pets/me') {
          return (200, petsMeJson(treats: 2));
        }
        if (options.path == '/pets/species') {
          return (200, [petSpeciesJson(id: 'owl', name: 'Owl')]);
        }
        return (404, {'detail': 'missing'});
      });
      final analytics = FakeAnalytics();
      final container = await _container(adapter, analytics: analytics);
      final notifier = container.read(petsProvider.notifier);

      final pet = await notifier.adopt(speciesId: 'owl');

      expect(pet?.id, 'new');
      expect(analytics.events.single.name, 'pet_adopted');
      expect(analytics.events.single.properties, {'species_id': 'owl'});
      final post = adapter.requests.firstWhere((r) => r.method == 'POST');
      expect(post.data, {'species_id': 'owl'});
      expect(container.read(petsProvider).species.single.id, 'owl');
    },
  );

  test('upsertPet keeps a single primary', () {
    final pets = [
      petJson(id: 'a', isPrimary: true),
      petJson(id: 'b', isPrimary: false),
    ].map(Pet.fromJson).toList();
    final next = upsertPet(
      pets,
      Pet.fromJson(petJson(id: 'b', isPrimary: true)),
    );
    expect(next.where((p) => p.isPrimary).map((p) => p.id), ['b']);
    expect(next, hasLength(2));
  });

  test('a failed adopt tracks nothing', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter(
      (options) => (400, {'detail': 'Not enough treats'}),
    );
    final container = await _container(adapter, analytics: analytics);

    final pet = await container
        .read(petsProvider.notifier)
        .adopt(speciesId: 'owl');

    expect(pet, isNull);
    expect(analytics.events, isEmpty);
  });
}
