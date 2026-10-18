import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/treasure/data/treasure_card_meta.dart';
import 'package:upfler_mobile/features/treasure/data/treasure_repository.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/models/treasure_me.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import 'treasure_fixtures.dart';

Future<ProviderContainer> _container(FakeResponderAdapter adapter) async {
  final container = ProviderContainer(
    overrides: await testOverrides(adapter: adapter),
  );
  addTearDown(container.dispose);
  return container;
}

class _CancelledMeRepository extends TreasureRepository {
  _CancelledMeRepository(super.dio);

  @override
  Future<TreasureMe> fetchMe() {
    throw DioException.requestCancelled(
      requestOptions: RequestOptions(path: '/treasure/me'),
      reason: 'superseded',
    );
  }
}

FakeResponderAdapter _adapter({
  Object? openBody,
  int openStatus = 200,
  Object? claimBody,
  int claimStatus = 200,
}) {
  return FakeResponderAdapter((options) {
    switch ('${options.method} ${options.path}') {
      case 'GET /treasure/me':
        return (200, treasureMeJson());
      case 'GET /treasure/catalog':
        return (200, treasureCatalogJson());
      case 'GET /treasure/history':
        return (200, [chestOpeningJson(id: 'old')]);
      case 'POST /treasure/chests/WOODEN/open':
        return (openStatus, openBody ?? chestOpeningJson());
      case 'POST /treasure/chests/IRON/open':
        return (openStatus, chestOpeningJson(id: 'iron', tier: 'IRON'));
      case 'POST /treasure/daily-claim':
        return (claimStatus, claimBody ?? {'tier': 'IRON'});
    }
    return (404, {'detail': 'missing ${options.path}'});
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('fetchTreasure maps counts, unlocks and the daily flag', () async {
    final adapter = _adapter();
    final container = await _container(adapter);

    await container.read(treasureProvider.notifier).fetchTreasure();

    final state = container.read(treasureProvider);
    expect(state.chestCount(ChestTier.wooden), 2);
    expect(state.chestCount(ChestTier.gold), 1);
    expect(state.cardCount('accessory:blush'), 4);
    expect(state.isUnlocked('accessory:blush'), isTrue);
    expect(state.stats.totalChestsOpened, 7);
    expect(state.canClaimDaily, isTrue);
    expect(state.loaded, isTrue);
  });

  test(
    'fetchCatalog resolves cards with website copy and chest totals',
    () async {
      final container = await _container(_adapter());

      await container.read(treasureProvider.notifier).fetchCatalog();

      final state = container.read(treasureProvider);
      expect(state.catalogLoaded, isTrue);
      expect(state.chestCardCounts[ChestTier.gold], 5);
      final owl = state.cards.firstWhere((c) => c.id == 'pet_owl');
      expect(owl.isPet, isTrue);
      expect(owl.description, startsWith('A wise cosmic owl'));
      expect(owl.petSpecies, 'owl');
      final blush = state.cards.firstWhere((c) => c.id == 'accessory:blush');
      expect(blush.name, 'Rosy Anime Blush');
      expect(blush.slot, 'accessory');
    },
  );

  test(
    'a cancelled latest fetch clears loading without marking loaded',
    () async {
      final adapter = _adapter();
      final container = ProviderContainer(
        overrides: [
          ...await testOverrides(adapter: adapter),
          treasureRepositoryProvider.overrideWithValue(
            _CancelledMeRepository(Dio()),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(treasureProvider.notifier).fetchTreasure();

      final state = container.read(treasureProvider);
      expect(state.loading, isFalse);
      expect(state.loaded, isFalse);
      expect(state.error, isNull);
    },
  );

  test('openChest posts the tier and returns the drawn cards', () async {
    final adapter = _adapter();
    final container = await _container(adapter);
    final notifier = container.read(treasureProvider.notifier);
    await notifier.fetchCatalog();

    final result = await notifier.openChest(ChestTier.wooden);

    expect(result, isNotNull);
    expect(result!.tier, ChestTier.wooden);
    expect(result.drawn, hasLength(2));
    expect(result.drawn.first.card.name, 'Rosy Anime Blush');
    expect(result.drawn.first.previousCount, 3);
    expect(result.drawn.first.newCount, 4);
    expect(result.newUnlocks.map((c) => c.id), ['accessory:blush']);
    expect(
      adapter.requests.any(
        (r) => r.method == 'POST' && r.path == '/treasure/chests/WOODEN/open',
      ),
      isTrue,
    );
  });

  test('openChest keeps the error and returns null on failure', () async {
    final container = await _container(
      _adapter(openStatus: 409, openBody: {'detail': 'No chests left'}),
    );

    final result = await container
        .read(treasureProvider.notifier)
        .openChest(ChestTier.wooden);

    expect(result, isNull);
    expect(container.read(treasureProvider).error, 'No chests left');
  });

  test('claimDaily returns the tier and clears the daily flag', () async {
    final container = await _container(_adapter());
    final notifier = container.read(treasureProvider.notifier);
    await notifier.fetchTreasure();

    final tier = await notifier.claimDaily();

    expect(tier, ChestTier.iron);
    expect(container.read(treasureProvider).claiming, isFalse);
  });

  test('fetchHistory resolves cards from the catalog', () async {
    final container = await _container(_adapter());
    final notifier = container.read(treasureProvider.notifier);
    await notifier.fetchCatalog();

    await notifier.fetchHistory();

    final history = container.read(treasureProvider).history;
    expect(history.single.id, 'old');
    expect(history.single.drawn.last.card.isPet, isTrue);
  });

  test('every catalog preview config parses into a pixel avatar config', () {
    for (final entry in treasureCardMeta.entries) {
      final preview = entry.value.avatarPreview;
      if (preview == null) {
        continue;
      }
      expect(
        () => PixelAvatarConfig.fromJson({...preview, 'background': 'none'}),
        returnsNormally,
        reason: entry.key,
      );
    }
  });

  test('fallback card derives slot or pet species from the id', () {
    final skin = fallbackCollectibleCard('glasses:vrVisor');
    expect(skin.slot, 'glasses');
    expect(skin.isPet, isFalse);
    final pet = fallbackCollectibleCard('pet_dragon');
    expect(pet.isPet, isTrue);
    expect(pet.targetValue, 'dragon');
  });
}
