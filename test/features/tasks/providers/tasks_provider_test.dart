import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/data/tasks_repository.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> _taskJson(
  String id, {
  bool completed = false,
  Object? rewards,
}) => {
  'id': id,
  'title': 'Task $id',
  'completed': completed,
  'publishing_type': 'PRIVATE',
  'end_time': null,
  'created_at': '2026-10-14T09:00:00Z',
  'completed_at': completed ? '2026-10-14T10:00:00Z' : null,
  'rewards': rewards,
};

Map<String, dynamic> _page(List<Map<String, dynamic>> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 100,
  'pages': 1,
};

ProviderContainer _container(
  FakeResponderAdapter adapter, {
  FakeAnalytics? analytics,
}) {
  return ProviderContainer.test(
    overrides: [
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
      currentUsernameProvider.overrideWithValue('anubhav'),
      tasksRepositoryProvider.overrideWithValue(
        TasksRepository(buildFakeDio(adapter)),
      ),
    ],
  );
}

void main() {
  test('fetch loads tasks and stats feed the totals', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 1, 'open_total': 2});
      }
      return (200, _page([_taskJson('a'), _taskJson('b', completed: true)]));
    });
    final container = _container(adapter);
    final controller = container.read(tasksProvider.notifier);

    await controller.fetch();
    await controller.fetchStats();

    final state = container.read(tasksProvider);
    expect(state.tasks.map((t) => t.id), ['a', 'b']);
    expect(state.loading, isFalse);
    expect(state.error, isNull);
    expect(state.completedTotal, 1);
    expect(state.openTotal, 2);
  });

  test(
    'complete updates optimistically and returns the reward summary',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.method == 'PATCH') {
          return (
            200,
            _taskJson(
              'a',
              completed: true,
              rewards: {
                'xp': 10,
                'treats': 1,
                'pet_xp': 0,
                'leveled_up': false,
                'new_level': null,
              },
            ),
          );
        }
        if (options.path == '/tasks/me/stats') {
          return (200, {'completed_total': 1, 'open_total': 0});
        }
        return (200, _page([_taskJson('a')]));
      });
      final container = _container(adapter);
      final controller = container.read(tasksProvider.notifier);
      await controller.fetch();
      await controller.fetchStats();

      final rewards = await controller.complete('a');

      expect(rewards?.xp, 10);
      final patch = adapter.requests.firstWhere((r) => r.method == 'PATCH');
      expect(patch.path, '/tasks/a');
      expect(patch.data, {'completed': true});
      expect(container.read(tasksProvider).tasks.single.completed, isTrue);
    },
  );

  test('a failed complete rolls back the task and totals', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') {
        return (500, {'detail': 'Boom'});
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 1});
      }
      return (200, _page([_taskJson('a')]));
    });
    final container = _container(adapter);
    final controller = container.read(tasksProvider.notifier);
    await controller.fetch();
    await controller.fetchStats();

    await expectLater(controller.complete('a'), throwsA(anything));

    final state = container.read(tasksProvider);
    expect(state.tasks.single.completed, isFalse);
    expect(state.completedTotal, 0);
    expect(state.openTotal, 1);
  });

  test(
    'delete removes the task and restores it when the request fails',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.method == 'DELETE') {
          return (500, {'detail': 'Boom'});
        }
        if (options.path == '/tasks/me/stats') {
          return (200, {'completed_total': 0, 'open_total': 2});
        }
        return (200, _page([_taskJson('a'), _taskJson('b')]));
      });
      final container = _container(adapter);
      final controller = container.read(tasksProvider.notifier);
      await controller.fetch();
      await controller.fetchStats();

      await expectLater(controller.delete('a'), throwsA(anything));

      final state = container.read(tasksProvider);
      expect(state.tasks.map((t) => t.id), ['a', 'b']);
      expect(state.openTotal, 2);
    },
  );

  test('create appends the task and bumps the open total', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, _taskJson('new'));
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 0});
      }
      return (200, _page([]));
    });
    final container = _container(adapter);
    final controller = container.read(tasksProvider.notifier);
    await controller.fetchStats();

    await controller.create(const TaskCreate(title: 'New one'));

    final state = container.read(tasksProvider);
    expect(state.tasks.map((t) => t.id), ['new']);
    expect(state.openTotal, 1);
    expect(adapter.requests.last.data, {
      'title': 'New one',
      'completed': false,
      'publishing_type': 'PRIVATE',
      'end_time': null,
    });
  });

  test('complete tracks task_completed once after the API succeeds', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') {
        return (200, _taskJson('a', completed: true));
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 1, 'open_total': 0});
      }
      return (200, _page([_taskJson('a')]));
    });
    final container = _container(adapter, analytics: analytics);
    final controller = container.read(tasksProvider.notifier);
    await controller.fetch();

    await controller.complete('a');

    expect(analytics.events, hasLength(1));
    expect(analytics.events.single.name, 'task_completed');
    expect(analytics.events.single.properties, {'task_id': 'a'});
  });

  test('a failed complete tracks nothing', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') return (500, {'detail': 'Boom'});
      return (200, _page([_taskJson('a')]));
    });
    final container = _container(adapter, analytics: analytics);
    final controller = container.read(tasksProvider.notifier);
    await controller.fetch();

    await expectLater(controller.complete('a'), throwsA(anything));

    expect(analytics.events, isEmpty);
  });

  test('uncomplete does not track task_completed', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') return (200, _taskJson('a'));
      return (200, _page([_taskJson('a', completed: true)]));
    });
    final container = _container(adapter, analytics: analytics);
    final controller = container.read(tasksProvider.notifier);
    await controller.fetch();

    await controller.uncomplete('a');

    expect(analytics.events, isEmpty);
  });
}
