import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_refresh.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

const _me = {
  'email': 'demo@upfler.test',
  'username': 'demo',
  'first_name': 'Demo',
  'xp_points': 0,
  'timezone': 'UTC',
};

const _refreshedPaths = ['/xp/me', '/xp/me/history', '/rewards/me', '/pets/me'];

final _probe = Provider<void Function()>(
  (ref) =>
      () => refreshAfterRewards(ref),
);

Future<void> _settle() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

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
  container
    ..listen(xpStatusProvider, (_, _) {})
    ..listen(xpHistoryProvider, (_, _) {})
    ..listen(rewardHistoryProvider, (_, _) {});
  await _settle();
  return container;
}

int _count(FakeResponderAdapter adapter, String path) {
  return adapter.requests.where((r) => r.path == path).length;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('refreshAfterRewards invalidates XP, rewards and pets', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/me') return (200, _me);
      return (200, <String, Object?>{});
    });
    final container = await _signedInContainer(adapter);
    final before = {for (final p in _refreshedPaths) p: _count(adapter, p)};

    container.read(_probe)();
    await _settle();

    for (final path in _refreshedPaths) {
      expect(_count(adapter, path), before[path]! + 1, reason: path);
    }
  });

  testWidgets('refreshAfterRewardsFromWidget invalidates the same providers', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/me') return (200, _me);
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
                ref
                  ..watch(xpStatusProvider)
                  ..watch(xpHistoryProvider)
                  ..watch(rewardHistoryProvider);
                return GestureDetector(
                  onTap: () => refreshAfterRewardsFromWidget(ref),
                  child: const Text('reward'),
                );
              },
            ),
          ),
        ),
      );
      await _settle();
    });
    final before = {for (final p in _refreshedPaths) p: _count(adapter, p)};

    await tester.runAsync(() async {
      await tester.tap(find.text('reward'));
      await _settle();
    });

    for (final path in _refreshedPaths) {
      expect(_count(adapter, path), before[path]! + 1, reason: path);
    }
  });
}
