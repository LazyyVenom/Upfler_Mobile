import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/gamification/data/gamification_repository.dart';
import 'package:upfler_mobile/features/gamification/models/wallet.dart';
import 'package:upfler_mobile/features/gamification/models/xp_history_point.dart';
import 'package:upfler_mobile/features/gamification/models/xp_status.dart';

import '../../../support/fake_responder_adapter.dart';

void main() {
  group('GamificationRepository', () {
    test('fetchXp calls GET /xp/me and parses XPStatus', () async {
      final adapter = FakeResponderAdapter.json({
        'xp': 1250,
        'level': 4,
        'required_xp': 1000,
        'level_name': 'Explorer',
        'tier': 'silver',
        'current_level_xp': 1000,
        'next_level_xp': 2000,
        'xp_into_level': 250,
        'xp_for_next_level': 750,
        'is_max_level': false,
      });
      final repo = GamificationRepository(buildFakeDio(adapter));

      final xp = await repo.fetchXp();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/xp/me');
      expect(adapter.last.queryParameters, isEmpty);
      expect(
        xp,
        const XpStatus(
          xp: 1250,
          level: 4,
          requiredXp: 1000,
          levelName: 'Explorer',
          tier: 'silver',
          currentLevelXp: 1000,
          nextLevelXp: 2000,
          xpIntoLevel: 250,
          xpForNextLevel: 750,
          isMaxLevel: false,
        ),
      );
    });

    test('fetchXp accepts null next level fields at max level', () async {
      final adapter = FakeResponderAdapter.json({
        'xp': 99999,
        'level': 50,
        'required_xp': 99999,
        'level_name': 'Legend',
        'tier': 'gold',
        'current_level_xp': 99999,
        'next_level_xp': null,
        'xp_into_level': 0,
        'xp_for_next_level': null,
        'is_max_level': true,
      });
      final repo = GamificationRepository(buildFakeDio(adapter));

      final xp = await repo.fetchXp();

      expect(xp.nextLevelXp, isNull);
      expect(xp.xpForNextLevel, isNull);
      expect(xp.isMaxLevel, isTrue);
    });

    test('fetchXpHistory calls GET /xp/me/history with default days', () async {
      final adapter = FakeResponderAdapter.json([
        {'date': '2026-10-13', 'xp': 40},
        {'date': '2026-10-14', 'xp': 75},
      ]);
      final repo = GamificationRepository(buildFakeDio(adapter));

      final points = await repo.fetchXpHistory();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/xp/me/history');
      expect(adapter.last.queryParameters, {'days': 30});
      expect(points, const [
        XpHistoryPoint(date: '2026-10-13', xp: 40),
        XpHistoryPoint(date: '2026-10-14', xp: 75),
      ]);
    });

    test('fetchXpHistory forwards the days parameter', () async {
      final adapter = FakeResponderAdapter.json(<Object>[]);
      final repo = GamificationRepository(buildFakeDio(adapter));

      final points = await repo.fetchXpHistory(days: 7);

      expect(adapter.last.queryParameters, {'days': 7});
      expect(points, isEmpty);
    });

    test('fetchRewards calls GET /rewards/me with default limit', () async {
      final adapter = FakeResponderAdapter.json([
        {
          'source_type': 'HABIT_LOG',
          'source_id': '3f2c9a1e-8b7d-4c6e-9f10-2a3b4c5d6e7f',
          'xp': 10,
          'treats': 2,
          'pet_xp': 5,
          'chest_tier': null,
          'created_at': '2026-10-14T09:30:00Z',
        },
        {
          'source_type': 'DAILY_CHEST',
          'source_id': '9a8b7c6d-5e4f-4a3b-8c2d-1e0f9a8b7c6d',
          'xp': 0,
          'treats': 0,
          'pet_xp': 0,
          'chest_tier': 'WOODEN',
          'created_at': '2026-10-13T08:00:00Z',
        },
      ]);
      final repo = GamificationRepository(buildFakeDio(adapter));

      final events = await repo.fetchRewards();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/rewards/me');
      expect(adapter.last.queryParameters, {'limit': 20});
      expect(events.length, 2);
      expect(events.first.sourceType, 'HABIT_LOG');
      expect(events.first.sourceId, '3f2c9a1e-8b7d-4c6e-9f10-2a3b4c5d6e7f');
      expect(events.first.xp, 10);
      expect(events.first.treats, 2);
      expect(events.first.petXp, 5);
      expect(events.first.chestTier, isNull);
      expect(events.first.createdAt, DateTime.utc(2026, 10, 14, 9, 30));
      expect(events.last.chestTier, 'WOODEN');
      expect(events.last.createdAt, DateTime.utc(2026, 10, 13, 8));
    });

    test('fetchRewards forwards the limit parameter', () async {
      final adapter = FakeResponderAdapter.json(<Object>[]);
      final repo = GamificationRepository(buildFakeDio(adapter));

      final events = await repo.fetchRewards(limit: 5);

      expect(adapter.last.queryParameters, {'limit': 5});
      expect(events, isEmpty);
    });

    test('fetchWallet calls GET /wallet/me and parses treats', () async {
      final adapter = FakeResponderAdapter.json({'treats': 42});
      final repo = GamificationRepository(buildFakeDio(adapter));

      final wallet = await repo.fetchWallet();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/wallet/me');
      expect(adapter.last.queryParameters, isEmpty);
      expect(wallet, const Wallet(treats: 42));
    });
  });
}
