import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/pets/data/pets_repository.dart';
import 'package:upfler_mobile/features/pets/models/adopt_method.dart';
import 'package:upfler_mobile/features/pets/models/adopt_pet_request.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';

import '../../../support/fake_responder_adapter.dart';

const _petId = '5b0c1d2e-3f4a-4b5c-8d6e-7f8091a2b3c4';

const _petJson = {
  'id': _petId,
  'species_id': 'fox',
  'nickname': 'Rusty',
  'is_primary': true,
  'level': 2,
  'xp': 140,
  'vitality': 80,
  'bond_points': 12,
  'wisdom_points': 4,
  'spirit_points': 6,
  'last_fed_at': '2026-10-14T07:00:00Z',
  'last_interacted_at': null,
  'unlocked_at': '2026-10-01T12:00:00Z',
};

final _expectedPet = Pet(
  id: _petId,
  speciesId: 'fox',
  nickname: 'Rusty',
  isPrimary: true,
  level: 2,
  xp: 140,
  vitality: 80,
  bondPoints: 12,
  wisdomPoints: 4,
  spiritPoints: 6,
  lastFedAt: DateTime.utc(2026, 10, 14, 7),
  lastInteractedAt: null,
  unlockedAt: DateTime.utc(2026, 10, 1, 12),
);

Map<String, dynamic> _actionJson({bool leveledUp = false}) => {
  'pet': _petJson,
  'treats': 35,
  'rewarded': true,
  'leveled_up': leveledUp,
};

void main() {
  group('PetsRepository', () {
    test('fetchMe calls GET /pets/me and parses the roster', () async {
      final adapter = FakeResponderAdapter.json({
        'pets': [_petJson],
        'treats': 35,
        'visited_today': false,
      });
      final repo = PetsRepository(buildFakeDio(adapter));

      final me = await repo.fetchMe();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/pets/me');
      expect(adapter.last.queryParameters, isEmpty);
      expect(me.pets, [_expectedPet]);
      expect(me.treats, 35);
      expect(me.visitedToday, isFalse);
    });

    test('fetchSpecies calls GET /pets/species and parses species', () async {
      final adapter = FakeResponderAdapter.json([
        {
          'id': 'fox',
          'name': 'Fox',
          'title': 'Swift Companion',
          'description': 'Quick and curious.',
          'perk': '+10% XP',
          'starter_available': true,
          'unlock_card_id': null,
          'is_unlocked': true,
        },
        {
          'id': 'owl',
          'name': 'Owl',
          'title': null,
          'description': null,
          'perk': null,
          'starter_available': false,
          'unlock_card_id': 'pet-owl',
          'is_unlocked': false,
        },
      ]);
      final repo = PetsRepository(buildFakeDio(adapter));

      final species = await repo.fetchSpecies();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/pets/species');
      expect(species.length, 2);
      expect(species.first.id, 'fox');
      expect(species.first.title, 'Swift Companion');
      expect(species.first.starterAvailable, isTrue);
      expect(species.first.unlockCardId, isNull);
      expect(species.first.isUnlocked, isTrue);
      expect(species.last.title, isNull);
      expect(species.last.unlockCardId, 'pet-owl');
      expect(species.last.isUnlocked, isFalse);
    });

    test('adopt posts species, nickname and method to /pets', () async {
      final adapter = FakeResponderAdapter.json(_petJson);
      final repo = PetsRepository(buildFakeDio(adapter));

      final pet = await repo.adopt(
        const AdoptPetRequest(
          speciesId: 'fox',
          nickname: 'Rusty',
          method: AdoptMethod.treats,
        ),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/pets');
      expect(adapter.last.data, {
        'species_id': 'fox',
        'nickname': 'Rusty',
        'method': 'TREATS',
      });
      expect(pet, _expectedPet);
    });

    test(
      'adopt omits nickname when not provided and sends CARDS method',
      () async {
        final adapter = FakeResponderAdapter.json(_petJson);
        final repo = PetsRepository(buildFakeDio(adapter));

        await repo.adopt(
          const AdoptPetRequest(speciesId: 'fox', method: AdoptMethod.cards),
        );

        expect(adapter.last.data, {'species_id': 'fox', 'method': 'CARDS'});
      },
    );

    test('rename patches /pets/{id} with the nickname body', () async {
      final adapter = FakeResponderAdapter.json(_petJson);
      final repo = PetsRepository(buildFakeDio(adapter));

      final pet = await repo.rename(_petId, 'Rusty');

      expect(adapter.last.method, 'PATCH');
      expect(adapter.last.path, '/pets/$_petId');
      expect(adapter.last.data, {'nickname': 'Rusty'});
      expect(pet, _expectedPet);
    });

    test('makePrimary posts to /pets/{id}/primary', () async {
      final adapter = FakeResponderAdapter.json(_petJson);
      final repo = PetsRepository(buildFakeDio(adapter));

      final pet = await repo.makePrimary(_petId);

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/pets/$_petId/primary');
      expect(adapter.last.data, isNull);
      expect(pet, _expectedPet);
    });

    test('feed posts to /pets/{id}/feed and parses the action', () async {
      final adapter = FakeResponderAdapter.json(_actionJson(leveledUp: true));
      final repo = PetsRepository(buildFakeDio(adapter));

      final action = await repo.feed(_petId);

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/pets/$_petId/feed');
      expect(action.pet, _expectedPet);
      expect(action.treats, 35);
      expect(action.rewarded, isTrue);
      expect(action.leveledUp, isTrue);
    });

    test(
      'interact posts to /pets/{id}/interact and parses the action',
      () async {
        final adapter = FakeResponderAdapter.json(_actionJson());
        final repo = PetsRepository(buildFakeDio(adapter));

        final action = await repo.interact(_petId);

        expect(adapter.last.method, 'POST');
        expect(adapter.last.path, '/pets/$_petId/interact');
        expect(action.leveledUp, isFalse);
        expect(action.pet.id, _petId);
      },
    );

    test(
      'dailyVisit posts to /pets/daily-visit and parses the action',
      () async {
        final adapter = FakeResponderAdapter.json(_actionJson());
        final repo = PetsRepository(buildFakeDio(adapter));

        final action = await repo.dailyVisit();

        expect(adapter.last.method, 'POST');
        expect(adapter.last.path, '/pets/daily-visit');
        expect(adapter.last.data, isNull);
        expect(action.treats, 35);
        expect(action.rewarded, isTrue);
      },
    );
  });
}
