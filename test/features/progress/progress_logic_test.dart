import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/gamification/models/reward_event.dart';
import 'package:upfler_mobile/features/gamification/widgets/recent_rewards_widget.dart';
import 'package:upfler_mobile/features/habits/models/habit_overview.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';

import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';

import '../../support/test_app.dart';
import 'progress_fixtures.dart';

Future<void> _until(bool Function() condition) async {
  for (var i = 0; i < 200 && !condition(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }
}

void main() {
  group('computeMultiHabitAnalytics', () {
    test('derives today, pending count, day logs and synergy', () {
      final overview = HabitOverview.fromJson(overviewJson);
      final habits = [
        UserHabit.fromJson(userHabitsJson.first as Map<String, dynamic>),
      ];
      final data = computeMultiHabitAnalytics(overview, habits);

      expect(data.rows, hasLength(1));
      final row = data.rows.single;
      expect(row.name, 'Read');
      expect(row.periodValue, 4);
      expect(row.days.last.hasLog, isTrue);
      expect(row.days.last.isCompleted, isFalse);
      expect(row.days.last.percentage, 40);
      expect(row.days.first.percentage, 100);
      expect(data.overallTodayRate, 0);
      expect(data.pendingCount, 1);
      expect(data.dailySynergy.last.dayNumber, '14');
      expect(data.dailySynergy.first.isPerfectDay, isTrue);
      expect(data.dailySynergy.last.isPerfectDay, isFalse);
    });

    test('returns empty data when there are no habits', () {
      final overview = HabitOverview.fromJson({
        'start_date': '2026-10-05',
        'end_date': '2026-10-14',
        'habits': <Object?>[],
        'daily_summary': <Object?>[],
        'today': {'completed': 0, 'total': 0, 'rate': 0.0},
      });
      final data = computeMultiHabitAnalytics(overview, const []);
      expect(data.rows, isEmpty);
      expect(data.dailySynergy, isEmpty);
    });
  });

  group('formatProgressDisplay', () {
    test('formats rupee prefix with Indian grouping', () {
      final display = formatProgressDisplay(
        currentValue: 150000,
        targetValue: 500000,
        unit: '₹',
        unitPosition: UnitPosition.prefix,
      );
      expect(display.valueDisplay, '₹1,50,000.00 / ₹5,00,000.00');
      expect(display.percentage, 30);
      expect(display.percentageDisplay, '30%');
    });

    test('formats suffix units and fractional percentages', () {
      final display = formatProgressDisplay(
        currentValue: 1,
        targetValue: 3,
        unit: 'Chapters',
        unitPosition: UnitPosition.suffix,
      );
      expect(display.valueDisplay, '1 / 3 Chapters');
      expect(display.percentageDisplay, '33.33%');
    });

    test('caps percentage at 100', () {
      final display = formatProgressDisplay(
        currentValue: 30,
        targetValue: 10,
        unit: '',
        unitPosition: UnitPosition.suffix,
      );
      expect(display.percentage, 100);
      expect(display.valueDisplay, '30 / 10');
    });
  });

  test('colorThemeKeyOf falls back to indigo', () {
    expect(colorThemeKeyOf('rose'), ColorThemeKey.rose);
    expect(colorThemeKeyOf('unknown'), ColorThemeKey.indigo);
    expect(colorThemeKeyOf(null), ColorThemeKey.indigo);
  });

  test('rewardSummary describes xp, treats and caps', () {
    RewardEvent event({
      int xp = 0,
      int treats = 0,
      String source = 'HABIT_COMPLETE',
    }) => RewardEvent(
      sourceType: source,
      sourceId: 's',
      xp: xp,
      treats: treats,
      petXp: 0,
      createdAt: DateTime.utc(2026, 10, 1),
    );
    expect(rewardSummary(event(xp: 10, treats: -2)), '+10 XP · -2 treats');
    expect(rewardSummary(event()), 'Daily cap reached');
    expect(rewardSummary(event(source: 'STARTER_PACK')), 'Starter chests');
  });

  group('customProgressProvider', () {
    test('addProgress posts the amount and refreshes the tracker', () async {
      final adapter = progressAdapter();
      final overrides = await testOverrides(adapter: adapter);
      final c = ProviderContainer(
        overrides: [
          ...overrides,
          currentUsernameProvider.overrideWith((ref) => 'demo'),
        ],
      );
      addTearDown(c.dispose);
      final sub = c.listen(customProgressProvider, (_, _) {});
      addTearDown(sub.close);
      await _until(() => c.read(customProgressProvider).items.isNotEmpty);

      final ok = await c
          .read(customProgressProvider.notifier)
          .addProgress('t1', 2);
      expect(ok, isTrue);
      final post = adapter.requests.lastWhere((r) => r.method == 'POST');
      expect(post.path, '/progress-trackers/t1/entries');
      expect(post.data, {'amount': 2.0, 'note': null});
    });

    test('deleteItem removes the tracker locally', () async {
      final adapter = progressAdapter();
      final overrides = await testOverrides(adapter: adapter);
      final c = ProviderContainer(
        overrides: [
          ...overrides,
          currentUsernameProvider.overrideWith((ref) => 'demo'),
        ],
      );
      addTearDown(c.dispose);
      final sub = c.listen(customProgressProvider, (_, _) {});
      addTearDown(sub.close);
      await _until(() => c.read(customProgressProvider).items.isNotEmpty);
      expect(c.read(customProgressProvider).items.map((t) => t.id), ['t1']);

      final ok = await c.read(customProgressProvider.notifier).deleteItem('t1');
      expect(ok, isTrue);
      expect(c.read(customProgressProvider).items, isEmpty);
      expect(adapter.requests.any((r) => r.method == 'DELETE'), isTrue);
    });
  });
}
