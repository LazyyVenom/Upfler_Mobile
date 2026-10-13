import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/goals/data/goals_repository.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';

import '../../support/fake_responder_adapter.dart';

const _goalId = '3c9e8a10-1f2b-4d3c-9a8b-7e6d5c4b3a21';

Map<String, dynamic> _goalJson({String? description, String? quote}) => {
  'id': _goalId,
  'title': 'Run a marathon',
  'description': description,
  'quote': quote,
  'publishing_type': 'PUBLIC',
  'created_at': '2026-10-01T08:30:00Z',
};

void main() {
  test('fetchMine pages through all goals', () async {
    final adapter = FakeResponderAdapter((options) {
      final page = options.queryParameters['page'] as int;
      return (
        200,
        {
          'items': [_goalJson(description: 'Train three times a week')],
          'total': 2,
          'page': page,
          'size': 100,
          'pages': 2,
        },
      );
    });
    final repo = GoalsRepository(buildFakeDio(adapter));

    final goals = await repo.fetchMine();

    expect(adapter.requests.map((r) => r.path), ['/goals/me', '/goals/me']);
    expect(adapter.requests.map((r) => r.queryParameters['page']), [1, 2]);
    expect(goals, hasLength(2));
    expect(goals.first.description, 'Train three times a week');
    expect(goals.first.quote, isNull);
    expect(goals.first.publishingType, PublishingType.public);
    expect(goals.first.createdAt, DateTime.utc(2026, 10, 1, 8, 30));
  });

  test('create posts the goal body and parses the response', () async {
    final adapter = FakeResponderAdapter.json(
      _goalJson(description: 'Train', quote: 'Keep going'),
    );
    final repo = GoalsRepository(buildFakeDio(adapter));

    final goal = await repo.create(
      const GoalCreate(
        title: 'Run a marathon',
        description: 'Train',
        quote: 'Keep going',
        publishingType: PublishingType.public,
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/goals');
    expect(request.data, {
      'title': 'Run a marathon',
      'description': 'Train',
      'quote': 'Keep going',
      'publishing_type': 'PUBLIC',
    });
    expect(goal.quote, 'Keep going');
  });

  test('update sends only the fields that were set', () async {
    final adapter = FakeResponderAdapter.json(_goalJson());
    final repo = GoalsRepository(buildFakeDio(adapter));

    await repo.update(
      _goalId,
      const GoalUpdate(publishingType: PublishingType.friends),
    );

    final request = adapter.requests.single;
    expect(request.method, 'PATCH');
    expect(request.path, '/goals/$_goalId');
    expect(request.data, {'publishing_type': 'FRIENDS'});
  });

  test('update clears description and quote only when requested', () async {
    final adapter = FakeResponderAdapter.json(_goalJson());
    final repo = GoalsRepository(buildFakeDio(adapter));

    await repo.update(
      _goalId,
      const GoalUpdate(clearDescription: true, clearQuote: true),
    );

    expect(adapter.requests.single.data, {'description': null, 'quote': null});
  });

  test('delete calls the goal endpoint', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = GoalsRepository(buildFakeDio(adapter));

    await repo.delete(_goalId);

    expect(adapter.requests.single.method, 'DELETE');
    expect(adapter.requests.single.path, '/goals/$_goalId');
  });
}
