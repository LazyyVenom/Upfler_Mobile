import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';

import '../../../support/fake_responder_adapter.dart';

const _templateId = '6b1c8f2e-4a5d-4f0e-9d2a-1f2e3d4c5b6a';
const _logId = '9c2e7a10-2b3c-4d5e-8f60-112233445566';

const _logResponseJson = {
  'id': _logId,
  'template_id': _templateId,
  'value': 2,
  'date': '2026-10-14',
  'log_note': 'Morning',
  'status': 'INCOMPLETE',
  'logged_at': '2026-10-14T08:30:00Z',
  'rewards': {
    'xp': 10,
    'treats': 2,
    'pet_xp': 5,
    'chest_tier': 'SILVER',
    'leveled_up': true,
    'new_level': 4,
  },
};

void main() {
  group('HabitLogsRepository', () {
    test('create posts a SET log by default and parses rewards', () async {
      final adapter = FakeResponderAdapter.json(_logResponseJson);
      final repo = HabitLogsRepository(buildFakeDio(adapter));

      final log = await repo.create(
        const HabitLogCreate(
          templateId: _templateId,
          value: 2,
          date: '2026-10-14',
          logNote: 'Morning',
        ),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/habits/logs');
      expect(adapter.last.data, {
        'template_id': _templateId,
        'value': 2.0,
        'date': '2026-10-14',
        'log_note': 'Morning',
        'mode': 'SET',
        'client_request_id': null,
      });
      expect(log.id, _logId);
      expect(log.status, HabitLogStatus.incomplete);
      expect(log.loggedAt, DateTime.utc(2026, 10, 14, 8, 30));
      expect(log.rewards!.xp, 10);
      expect(log.rewards!.chestTier, 'SILVER');
      expect(log.rewards!.leveledUp, isTrue);
      expect(log.rewards!.newLevel, 4);
    });

    test('create sends INCREMENT mode and client request id', () async {
      final adapter = FakeResponderAdapter.json({
        ..._logResponseJson,
        'rewards': null,
      });
      final repo = HabitLogsRepository(buildFakeDio(adapter));

      final log = await repo.create(
        const HabitLogCreate(
          templateId: _templateId,
          value: 1,
          date: '2026-10-14',
          mode: LogMode.increment,
          clientRequestId: '3f2504e0-4f89-41d3-9a0c-0305e82c3301',
        ),
      );

      expect(adapter.last.data, containsPair('mode', 'INCREMENT'));
      expect(
        adapter.last.data,
        containsPair(
          'client_request_id',
          '3f2504e0-4f89-41d3-9a0c-0305e82c3301',
        ),
      );
      expect(log.rewards, isNull);
    });

    test('fetch gets /habits/logs with filters', () async {
      final adapter = FakeResponderAdapter.json([
        {
          'id': _logId,
          'template_id': _templateId,
          'date': '2026-10-14',
          'value': 2,
          'status': 'COMPLETE',
          'log_note': null,
          'logged_at': null,
        },
      ]);
      final repo = HabitLogsRepository(buildFakeDio(adapter));

      final logs = await repo.fetch(
        templateId: _templateId,
        fromDate: '2026-10-01',
        toDate: '2026-10-14',
      );

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/habits/logs');
      expect(adapter.last.queryParameters, {
        'template_id': _templateId,
        'from_date': '2026-10-01',
        'to_date': '2026-10-14',
      });
      expect(logs.single.status, HabitLogStatus.complete);
      expect(logs.single.logNote, isNull);
      expect(logs.single.loggedAt, isNull);
    });

    test('fetch without filters sends no query parameters', () async {
      final adapter = FakeResponderAdapter.json(<Object>[]);
      final repo = HabitLogsRepository(buildFakeDio(adapter));

      final logs = await repo.fetch();

      expect(adapter.last.queryParameters, isEmpty);
      expect(logs, isEmpty);
    });

    test('remove deletes /habits/logs/{log_id}', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = HabitLogsRepository(buildFakeDio(adapter));

      await repo.remove(_logId);

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.path, '/habits/logs/$_logId');
    });
  });
}
