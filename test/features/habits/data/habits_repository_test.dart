import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';

import '../../../support/fake_responder_adapter.dart';

const _templateId = '6b1c8f2e-4a5d-4f0e-9d2a-1f2e3d4c5b6a';

const _userHabitJson = {
  'template_id': _templateId,
  'name': 'Drink water',
  'value': 3,
  'streak': 4,
  'target_value': 8,
  'unit_name': 'Glass',
  'unit_abbreviation': 'gl',
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PUBLIC',
};

const _statsJson = {
  'habit_id': _templateId,
  'start_date': '2026-10-01',
  'end_date': '2026-10-03',
  'data': {'2026-10-01': 8, '2026-10-02': 5.5},
  'days': {
    '2026-10-01': {'value': 8, 'status': 'COMPLETE'},
    '2026-10-02': {'value': 5.5, 'status': 'INCOMPLETE'},
  },
  'total_count': 2,
  'streak': 1,
  'longest_streak': 3,
  'completion_rate': 66.7,
  'target_value': 8,
  'target_type': 'DAILY',
  'unit_abbreviation': 'gl',
};

const _overviewJson = {
  'start_date': '2026-10-01',
  'end_date': '2026-10-07',
  'habits': [
    {
      'template_id': _templateId,
      'name': 'Drink water',
      'unit_abbreviation': 'gl',
      'target_value': 8,
      'target_type': 'DAILY',
      'streak': 4,
      'longest_streak': 9,
      'days': [
        {'date': '2026-10-07', 'value': 8, 'status': 'COMPLETE'},
      ],
    },
  ],
  'daily_summary': [
    {
      'date': '2026-10-07',
      'completed_count': 1,
      'total_habits': 2,
      'percentage': 50,
    },
  ],
  'today': {'completed': 1, 'total': 2, 'rate': 0.5},
};

void main() {
  group('HabitsRepository', () {
    test('fetchMine gets /habits/me and parses user habits', () async {
      final adapter = FakeResponderAdapter.json([_userHabitJson]);
      final repo = HabitsRepository(buildFakeDio(adapter));

      final habits = await repo.fetchMine();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/habits/me');
      expect(habits.single.templateId, _templateId);
      expect(habits.single.targetType, TargetType.daily);
      expect(habits.single.publishingType, PublishingType.public);
      expect(habits.single.unitAbbreviation, 'gl');
      expect(habits.single.value, 3.0);
    });

    test('take posts the request body to /habits', () async {
      final adapter = FakeResponderAdapter.json(null);
      final repo = HabitsRepository(buildFakeDio(adapter));

      await repo.take(
        const TakeHabitRequest(templateId: _templateId, targetValue: 8),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/habits');
      expect(adapter.last.data, {
        'template_id': _templateId,
        'target_value': 8.0,
        'target_type': 'DAILY',
        'publishing_type': 'PUBLIC',
      });
    });

    test('remove deletes /habits/{template_id}', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = HabitsRepository(buildFakeDio(adapter));

      await repo.remove(_templateId);

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.path, '/habits/$_templateId');
    });

    test('fetchStats gets per-habit stats without period by default', () async {
      final adapter = FakeResponderAdapter.json(_statsJson);
      final repo = HabitsRepository(buildFakeDio(adapter));

      final stats = await repo.fetchStats(_templateId);

      expect(adapter.last.path, '/habits/me/$_templateId/stats');
      expect(adapter.last.queryParameters, isEmpty);
      expect(stats.data['2026-10-01'], 8.0);
      expect(stats.data['2026-10-02'], 5.5);
      expect(stats.days['2026-10-02']!.status, HabitLogStatus.incomplete);
      expect(stats.targetType, TargetType.daily);
      expect(stats.longestStreak, 3);
    });

    test('fetchStats sends year and month when given', () async {
      final adapter = FakeResponderAdapter.json(_statsJson);
      final repo = HabitsRepository(buildFakeDio(adapter));

      await repo.fetchStats(_templateId, year: 2026, month: 10);

      expect(adapter.last.queryParameters, {'year': 2026, 'month': 10});
    });

    test('fetchPublicStats gets the processed public stats path', () async {
      final adapter = FakeResponderAdapter.json(_statsJson);
      final repo = HabitsRepository(buildFakeDio(adapter));

      final stats = await repo.fetchPublicStats(
        'jane doe',
        _templateId,
        year: 2026,
        month: 10,
      );

      expect(
        adapter.last.path,
        '/habits/users/jane%20doe/$_templateId/stats/processed',
      );
      expect(adapter.last.queryParameters, {'year': 2026, 'month': 10});
      expect(stats.habitId, _templateId);
    });

    test('fetchOverview sends days and parses the overview', () async {
      final adapter = FakeResponderAdapter.json(_overviewJson);
      final repo = HabitsRepository(buildFakeDio(adapter));

      final overview = await repo.fetchOverview(days: 7);

      expect(adapter.last.path, '/habits/me/stats/overview');
      expect(adapter.last.queryParameters, {'days': 7});
      expect(overview.habits.single.longestStreak, 9);
      expect(
        overview.habits.single.days.single.status,
        HabitLogStatus.complete,
      );
      expect(overview.dailySummary.single.percentage, 50);
      expect(overview.today.rate, 0.5);
    });

    test('fetchUnits gets /habits/units', () async {
      final adapter = FakeResponderAdapter.json([
        {
          'id': '0f8d1c2a-1111-4a2b-8c3d-000000000001',
          'name': 'Glass',
          'abbreviation': 'gl',
          'min_value': 0,
          'max_value': 20,
          'step_size': 1,
        },
      ]);
      final repo = HabitsRepository(buildFakeDio(adapter));

      final units = await repo.fetchUnits();

      expect(adapter.last.path, '/habits/units');
      expect(units.single.name, 'Glass');
      expect(units.single.maxValue, 20.0);
      expect(units.single.stepSize, 1.0);
    });
  });
}
