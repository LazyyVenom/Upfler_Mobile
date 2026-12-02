import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_refresh.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pet_reaction_provider.dart';
import 'package:upfler_mobile/shared/utils/reward_toasts.dart';

import '../../../support/settle.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';
import '../../../support/in_memory_token_storage.dart';

const _me = {
  'email': 'demo@upfler.test',
  'username': 'demo',
  'first_name': 'Demo',
  'xp_points': 0,
  'timezone': 'UTC',
};

const _refreshedPaths = ['/pets/me', '/pets/quote'];

const _noReward = RewardSummary(xp: 0, treats: 0, petXp: 0);
const _levelUpReward = RewardSummary(
  xp: 0,
  treats: 0,
  petXp: 0,
  leveledUp: true,
  newLevel: 4,
);
const _treatsReward = RewardSummary(xp: 0, treats: 5, petXp: 0);
const _petXpReward = RewardSummary(xp: 10, treats: 0, petXp: 8);

final _probe = Provider<void Function(RewardSummary?)>(
  (ref) =>
      (rewards) => refreshAfterRewards(ref, rewards),
);

Future<ProviderContainer> _signedInContainer(
  FakeResponderAdapter adapter,
) async {
  final container = ProviderContainer(
    overrides: await testOverrides(
      adapter: adapter,
      storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
    ),
  );
  addTearDown(container.dispose);
  container.listen(petQuoteProvider, (_, _) {});
  await settleAsync();
  return container;
}

int _count(FakeResponderAdapter adapter, String path) {
  return adapter.requests.where((r) => r.path == path).length;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('refreshAfterRewards refetches pets and the pet quote', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/me') return (200, _me);
      return (200, <String, Object?>{});
    });
    final container = await _signedInContainer(adapter);
    final before = {for (final p in _refreshedPaths) p: _count(adapter, p)};

    container.read(_probe)(_noReward);
    await settleAsync();

    for (final path in _refreshedPaths) {
      expect(_count(adapter, path), before[path]! + 1, reason: path);
    }
  });

  for (final entry in {
    'a level up': (_levelUpReward, 1),
    'no reward': (_noReward, 0),
    'null rewards': (null, 0),
  }.entries) {
    test('refreshAfterRewards refetches species for ${entry.key}', () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.path == '/users/me') return (200, _me);
        if (options.path == '/pets/species') return (200, <Object?>[]);
        return (200, <String, Object?>{});
      });
      final container = await _signedInContainer(adapter);
      final before = _count(adapter, '/pets/species');

      container.read(_probe)(entry.value.$1);
      await settleAsync();

      expect(_count(adapter, '/pets/species') - before, entry.value.$2);
    });
  }

  test('refreshAfterRewards makes the pet react only to pet XP', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/me') return (200, _me);
      return (200, <String, Object?>{});
    });
    final container = await _signedInContainer(adapter);

    container.read(_probe)(_treatsReward);
    container.read(_probe)(null);
    expect(container.read(petReactionProvider), 0);

    container.read(_probe)(_petXpReward);
    expect(container.read(petReactionProvider), 1);
    await settleAsync();
  });

  test('reward burst lists pet XP with a paw', () {
    final items = rewardBurstItems(_petXpReward);
    final pet = items.where((i) => i.label == '+8 pet XP');
    expect(pet, hasLength(1));
    expect(pet.single.icon, FontAwesomeIcons.paw);
    expect(
      rewardBurstItems(_treatsReward).where((i) => i.label.contains('pet')),
      isEmpty,
    );
  });

  testWidgets('refreshAfterRewardsFromWidget invalidates the same providers', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/me') return (200, _me);
      if (options.path == '/pets/species') return (200, <Object?>[]);
      return (200, <String, Object?>{});
    });
    final overrides = await testOverrides(
      adapter: adapter,
      storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
    );
    await tester.runAsync(() async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Consumer(
              builder: (context, ref, _) {
                ref.watch(petQuoteProvider);
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () =>
                          refreshAfterRewardsFromWidget(ref, _levelUpReward),
                      child: const Text('reward'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );
      await settleAsync();
    });
    final paths = [..._refreshedPaths, '/pets/species'];
    final before = {for (final p in paths) p: _count(adapter, p)};

    await tester.runAsync(() async {
      await tester.tap(find.text('reward'));
      await settleAsync();
    });

    for (final path in paths) {
      expect(_count(adapter, path), before[path]! + 1, reason: path);
    }
  });
}
