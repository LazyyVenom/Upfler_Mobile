import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/tasks/data/tasks_repository.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';

import '../../support/fake_responder_adapter.dart';

const _taskId = '7f0d1c2e-3b4a-4c5d-8e6f-112233445566';

Map<String, dynamic> _taskJson({bool completed = false, Object? rewards}) => {
  'title': 'Write report',
  'completed': completed,
  'publishing_type': 'FRIENDS',
  'end_time': '2026-10-15T18:00:00Z',
  'id': _taskId,
  'created_at': '2026-10-14T09:00:00Z',
  'completed_at': completed ? '2026-10-14T10:00:00Z' : null,
  'rewards': rewards,
};

void main() {
  test('fetchMine requests every page with filters and parses tasks', () async {
    final adapter = FakeResponderAdapter((options) {
      final page = options.queryParameters['page'] as int;
      return (
        200,
        {
          'items': [_taskJson(completed: page == 2)],
          'total': 2,
          'page': page,
          'size': 100,
          'pages': 2,
        },
      );
    });
    final repo = TasksRepository(buildFakeDio(adapter));

    final tasks = await repo.fetchMine(
      uncompletedOnly: false,
      startTime: DateTime.utc(2026, 10, 1),
      endTime: DateTime.utc(2026, 10, 31, 23, 59),
    );

    expect(adapter.requests, hasLength(2));
    for (final r in adapter.requests) {
      expect(r.method, 'GET');
      expect(r.path, '/tasks/me');
      expect(r.queryParameters['uncompleted_only'], false);
      expect(r.queryParameters['start_time'], '2026-10-01T00:00:00.000Z');
      expect(r.queryParameters['end_time'], '2026-10-31T23:59:00.000Z');
      expect(r.queryParameters['size'], 100);
    }
    expect(adapter.requests.map((r) => r.queryParameters['page']), [1, 2]);
    expect(tasks, hasLength(2));
    expect(tasks.first.title, 'Write report');
    expect(tasks.first.publishingType, PublishingType.friends);
    expect(tasks.first.endTime, DateTime.utc(2026, 10, 15, 18));
    expect(tasks.first.completed, isFalse);
    expect(tasks.last.completed, isTrue);
    expect(tasks.last.completedAt, DateTime.utc(2026, 10, 14, 10));
  });

  test('fetchMine omits filters that are not provided', () async {
    final adapter = FakeResponderAdapter.json({
      'items': <Map<String, dynamic>>[],
      'total': 0,
      'page': 1,
      'size': 100,
      'pages': 0,
    });
    final repo = TasksRepository(buildFakeDio(adapter));

    final tasks = await repo.fetchMine();

    expect(tasks, isEmpty);
    expect(adapter.requests.single.queryParameters, {'page': 1, 'size': 100});
  });

  test('fetchMine parses reward summaries on tasks', () async {
    final adapter = FakeResponderAdapter.json({
      'items': [
        _taskJson(
          completed: true,
          rewards: {
            'xp': 20,
            'treats': 2,
            'pet_xp': 5,
            'chest_tier': 'SILVER',
            'leveled_up': true,
            'new_level': 4,
          },
        ),
      ],
      'total': 1,
      'page': 1,
      'size': 100,
      'pages': 1,
    });
    final repo = TasksRepository(buildFakeDio(adapter));

    final task = (await repo.fetchMine()).single;

    expect(
      task.rewards,
      const RewardSummary(
        xp: 20,
        treats: 2,
        petXp: 5,
        chestTier: 'SILVER',
        leveledUp: true,
        newLevel: 4,
      ),
    );
  });

  test('fetchStats calls the stats endpoint', () async {
    final adapter = FakeResponderAdapter.json({
      'completed_total': 3,
      'open_total': 5,
    });
    final repo = TasksRepository(buildFakeDio(adapter));

    final stats = await repo.fetchStats();

    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/tasks/me/stats');
    expect(stats.completedTotal, 3);
    expect(stats.openTotal, 5);
  });

  test('create posts the task body and parses the response', () async {
    final adapter = FakeResponderAdapter.json(_taskJson());
    final repo = TasksRepository(buildFakeDio(adapter));

    final task = await repo.create(
      const TaskCreate(
        title: 'Write report',
        publishingType: PublishingType.friends,
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/tasks');
    expect(request.data, {
      'title': 'Write report',
      'completed': false,
      'publishing_type': 'FRIENDS',
      'end_time': null,
    });
    expect(task.id, _taskId);
  });

  test('update sends only the fields that were set', () async {
    final adapter = FakeResponderAdapter.json(_taskJson(completed: true));
    final repo = TasksRepository(buildFakeDio(adapter));

    final task = await repo.update(_taskId, const TaskUpdate(completed: true));

    final request = adapter.requests.single;
    expect(request.method, 'PATCH');
    expect(request.path, '/tasks/$_taskId');
    expect(request.data, {'completed': true});
    expect(task.completed, isTrue);
  });

  test('update clears end_time only when requested', () async {
    final adapter = FakeResponderAdapter.json(_taskJson());
    final repo = TasksRepository(buildFakeDio(adapter));

    await repo.update(_taskId, const TaskUpdate(clearEndTime: true));

    expect(adapter.requests.single.data, {'end_time': null});
  });

  test('update sends a new end_time when provided', () async {
    final adapter = FakeResponderAdapter.json(_taskJson());
    final repo = TasksRepository(buildFakeDio(adapter));

    await repo.update(
      _taskId,
      TaskUpdate(title: 'Renamed', endTime: DateTime.utc(2026, 10, 20)),
    );

    expect(adapter.requests.single.data, {
      'title': 'Renamed',
      'end_time': '2026-10-20T00:00:00.000Z',
    });
  });

  test('delete calls the task endpoint', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = TasksRepository(buildFakeDio(adapter));

    await repo.delete(_taskId);

    expect(adapter.requests.single.method, 'DELETE');
    expect(adapter.requests.single.path, '/tasks/$_taskId');
  });
}
