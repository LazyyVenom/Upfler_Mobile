import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/treasure/data/treasure_repository.dart';
import 'package:upfler_mobile/features/treasure/models/card_drop.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';

import '../../../support/fake_responder_adapter.dart';

const _chestOpeningJson = {
  'id': '7d1e2f3a-4b5c-4d6e-8f70-123456789abc',
  'tier': 'IRON',
  'drops': [
    {'card_id': 'skin-hair-curly', 'count': 1, 'is_new_unlock': true},
    {'card_id': 'pet-fox', 'count': 2, 'is_new_unlock': false},
  ],
  'opened_at': '2026-10-14T10:15:00Z',
};

void main() {
  group('TreasureRepository', () {
    test('fetchMe calls GET /treasure/me and parses the summary', () async {
      final adapter = FakeResponderAdapter.json({
        'chest_counts': {'WOODEN': 2, 'IRON': 1, 'GOLD': 0},
        'card_counts': {'skin-hair-curly': 3},
        'unlocked_card_ids': ['skin-hair-curly'],
        'stats': {'total_chests_opened': 7, 'total_cards_collected': 12},
        'can_claim_daily': true,
      });
      final repo = TreasureRepository(buildFakeDio(adapter));

      final me = await repo.fetchMe();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/treasure/me');
      expect(adapter.last.queryParameters, isEmpty);
      expect(me.chestCounts, {'WOODEN': 2, 'IRON': 1, 'GOLD': 0});
      expect(me.cardCounts, {'skin-hair-curly': 3});
      expect(me.unlockedCardIds, ['skin-hair-curly']);
      expect(me.stats.totalChestsOpened, 7);
      expect(me.stats.totalCardsCollected, 12);
      expect(me.canClaimDaily, isTrue);
    });

    test('openChest posts to /treasure/chests/{TIER}/open', () async {
      final adapter = FakeResponderAdapter.json(_chestOpeningJson);
      final repo = TreasureRepository(buildFakeDio(adapter));

      final opening = await repo.openChest(ChestTier.iron);

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/treasure/chests/IRON/open');
      expect(adapter.last.data, isNull);
      expect(opening.id, '7d1e2f3a-4b5c-4d6e-8f70-123456789abc');
      expect(opening.tier, ChestTier.iron);
      expect(opening.openedAt, DateTime.utc(2026, 10, 14, 10, 15));
      expect(opening.drops, const [
        CardDrop(cardId: 'skin-hair-curly', count: 1, isNewUnlock: true),
        CardDrop(cardId: 'pet-fox', count: 2, isNewUnlock: false),
      ]);
    });

    test('openChest maps each tier to its API path segment', () async {
      final adapter = FakeResponderAdapter.json(_chestOpeningJson);
      final repo = TreasureRepository(buildFakeDio(adapter));

      await repo.openChest(ChestTier.wooden);
      await repo.openChest(ChestTier.gold);

      expect(adapter.requests[0].path, '/treasure/chests/WOODEN/open');
      expect(adapter.requests[1].path, '/treasure/chests/GOLD/open');
    });

    test('claimDaily posts to /treasure/daily-claim', () async {
      final adapter = FakeResponderAdapter.json({'tier': 'WOODEN'});
      final repo = TreasureRepository(buildFakeDio(adapter));

      final claim = await repo.claimDaily();

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/treasure/daily-claim');
      expect(claim.tier, ChestTier.wooden);
    });

    test('fetchCatalog calls GET /treasure/catalog and parses cards', () async {
      final adapter = FakeResponderAdapter.json({
        'chests': [
          {'tier': 'WOODEN', 'skin_cards': 1, 'pet_cards': 0},
          {'tier': 'GOLD', 'skin_cards': 2, 'pet_cards': 1},
        ],
        'cards': [
          {
            'id': 'skin-hair-curly',
            'name': 'Curly Hair',
            'category': 'SKIN',
            'slot': 'hairStyle',
            'target_value': 'curly',
            'required_count': 3,
          },
          {
            'id': 'pet-fox',
            'name': 'Fox',
            'category': 'PET',
            'slot': null,
            'target_value': null,
            'required_count': 5,
          },
        ],
      });
      final repo = TreasureRepository(buildFakeDio(adapter));

      final catalog = await repo.fetchCatalog();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/treasure/catalog');
      expect(catalog.chests.length, 2);
      expect(catalog.chests.first.tier, ChestTier.wooden);
      expect(catalog.chests.first.skinCards, 1);
      expect(catalog.chests.first.petCards, 0);
      expect(catalog.chests.last.tier, ChestTier.gold);
      expect(catalog.cards.length, 2);
      expect(catalog.cards.first.slot, 'hairStyle');
      expect(catalog.cards.first.targetValue, 'curly');
      expect(catalog.cards.first.requiredCount, 3);
      expect(catalog.cards.last.category, 'PET');
      expect(catalog.cards.last.slot, isNull);
      expect(catalog.cards.last.targetValue, isNull);
    });

    test(
      'fetchHistory calls GET /treasure/history with default limit',
      () async {
        final adapter = FakeResponderAdapter.json([_chestOpeningJson]);
        final repo = TreasureRepository(buildFakeDio(adapter));

        final history = await repo.fetchHistory();

        expect(adapter.last.method, 'GET');
        expect(adapter.last.path, '/treasure/history');
        expect(adapter.last.queryParameters, {'limit': 20});
        expect(history.single.tier, ChestTier.iron);
        expect(history.single.drops.length, 2);
      },
    );

    test('fetchHistory forwards the limit parameter', () async {
      final adapter = FakeResponderAdapter.json(<Object>[]);
      final repo = TreasureRepository(buildFakeDio(adapter));

      final history = await repo.fetchHistory(limit: 3);

      expect(adapter.last.queryParameters, {'limit': 3});
      expect(history, isEmpty);
    });
  });
}
