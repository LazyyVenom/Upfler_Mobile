import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/goals/data/goals_repository.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> _goalJson(String id) => {
  'id': id,
  'title': 'Goal $id',
  'description': null,
  'quote': null,
  'publishing_type': 'PRIVATE',
  'created_at': '2026-10-01T08:30:00Z',
};

ProviderContainer _container(FakeResponderAdapter adapter) {
  return ProviderContainer.test(
    overrides: [
      currentUsernameProvider.overrideWithValue('anubhav'),
      goalsRepositoryProvider.overrideWithValue(
        GoalsRepository(buildFakeDio(adapter)),
      ),
    ],
  );
}

void main() {
  test('fetch loads goals across pages', () async {
    final adapter = FakeResponderAdapter((options) {
      final page = options.queryParameters['page'] as int;
      return (
        200,
        {
          'items': [_goalJson('g$page')],
          'total': 2,
          'page': page,
          'size': 100,
          'pages': 2,
        },
      );
    });
    final container = _container(adapter);

    await container.read(goalsProvider.notifier).fetch();

    final state = container.read(goalsProvider);
    expect(state.goals.map((g) => g.id), ['g1', 'g2']);
    expect(state.loading, isFalse);
  });

  test('create, update and delete keep the goal list in sync', () async {
    final adapter = FakeResponderAdapter((options) {
      switch (options.method) {
        case 'POST':
          return (201, _goalJson('new'));
        case 'PATCH':
          return (200, {..._goalJson('new'), 'title': 'Renamed'});
        case 'DELETE':
          return (204, null);
        default:
          return (
            200,
            {
              'items': [_goalJson('a')],
              'total': 1,
              'page': 1,
              'size': 100,
              'pages': 1,
            },
          );
      }
    });
    final container = _container(adapter);
    final controller = container.read(goalsProvider.notifier);
    await controller.fetch();

    await controller.create(
      const GoalCreate(title: 'New', publishingType: PublishingType.private),
    );
    expect(container.read(goalsProvider).goals.map((g) => g.id), ['a', 'new']);

    await controller.update(
      'new',
      const GoalUpdate(title: 'Renamed', clearDescription: true),
    );
    expect(container.read(goalsProvider).goals.last.title, 'Renamed');
    final patch = adapter.requests.firstWhere((r) => r.method == 'PATCH');
    expect(patch.path, '/goals/new');
    expect(patch.data, {'title': 'Renamed', 'description': null});

    await controller.delete('a');
    expect(container.read(goalsProvider).goals.map((g) => g.id), ['new']);
  });

  test('refreshIfStale refetches only after the freshness window', () async {
    var now = DateTime.utc(2026, 12, 10);
    final adapter = FakeResponderAdapter(
      (_) => (
        200,
        {
          'items': [_goalJson('g1')],
          'total': 1,
          'page': 1,
          'size': 100,
          'pages': 1,
        },
      ),
    );
    final container = ProviderContainer.test(
      overrides: [
        currentUsernameProvider.overrideWithValue('anubhav'),
        goalsRepositoryProvider.overrideWithValue(
          GoalsRepository(buildFakeDio(adapter)),
        ),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    final goals = container.read(goalsProvider.notifier);

    await goals.refreshIfStale();
    await goals.refreshIfStale();
    expect(adapter.requests, hasLength(1));

    now = now.add(const Duration(seconds: 59));
    await goals.refreshIfStale();
    expect(adapter.requests, hasLength(1));

    now = now.add(const Duration(seconds: 2));
    await goals.refreshIfStale();
    expect(adapter.requests, hasLength(2));
  });
}
