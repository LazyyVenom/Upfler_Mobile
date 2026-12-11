import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/learnings/data/learnings_repository.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';

import '../../support/fake_responder_adapter.dart';

const _learningId = 'a1b2c3d4-e5f6-4a7b-8c9d-0e1f2a3b4c5d';

Map<String, dynamic> _learningJson({String? category, Object? rewards}) => {
  'title': 'Compound interest',
  'takeaway': 'Small consistent steps add up',
  'category': category,
  'id': _learningId,
  'user_id': '99999999-8888-4777-8666-555555555555',
  'created_at': '2026-10-10T07:00:00Z',
  'updated_at': '2026-10-11T07:00:00Z',
  'rewards': rewards,
};

void main() {
  test('list pages until the total is collected', () async {
    final adapter = FakeResponderAdapter((options) {
      final page = options.queryParameters['page'] as int;
      return (
        200,
        {
          'items': [_learningJson(category: page == 1 ? 'Finance' : null)],
          'total': 2,
        },
      );
    });
    final repo = LearningsRepository(buildFakeDio(adapter));

    final learnings = await repo.list();

    expect(adapter.requests, hasLength(2));
    for (final r in adapter.requests) {
      expect(r.method, 'GET');
      expect(r.path, '/learnings');
      expect(r.queryParameters['size'], 100);
    }
    expect(learnings, hasLength(2));
    expect(learnings.first.category, 'Finance');
    expect(learnings.first.userId, '99999999-8888-4777-8666-555555555555');
    expect(learnings.first.updatedAt, DateTime.utc(2026, 10, 11, 7));
    expect(learnings.last.category, isNull);
  });

  test('list stops after one page when the list is empty', () async {
    final adapter = FakeResponderAdapter.json({
      'items': <Map<String, dynamic>>[],
      'total': 0,
    });
    final repo = LearningsRepository(buildFakeDio(adapter));

    final learnings = await repo.list();

    expect(learnings, isEmpty);
    expect(adapter.requests, hasLength(1));
  });

  test('create posts the learning body and parses the response', () async {
    final adapter = FakeResponderAdapter.json(
      _learningJson(
        category: 'Finance',
        rewards: {'xp': 10, 'treats': 0, 'pet_xp': 1},
      ),
    );
    final repo = LearningsRepository(buildFakeDio(adapter));

    final learning = await repo.create(
      const LearningCreate(
        title: 'Compound interest',
        takeaway: 'Small consistent steps add up',
        category: 'Finance',
        publishingType: PublishingType.private,
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/learnings');
    expect(request.data, {
      'title': 'Compound interest',
      'takeaway': 'Small consistent steps add up',
      'category': 'Finance',
      'publishing_type': 'PRIVATE',
    });
    expect(learning.rewards?.xp, 10);
    expect(learning.rewards?.petXp, 1);
  });

  test('update sends only the fields that were set', () async {
    final adapter = FakeResponderAdapter.json(_learningJson());
    final repo = LearningsRepository(buildFakeDio(adapter));

    await repo.update(_learningId, const LearningUpdate(takeaway: 'Updated'));

    final request = adapter.requests.single;
    expect(request.method, 'PATCH');
    expect(request.path, '/learnings/$_learningId');
    expect(request.data, {'takeaway': 'Updated'});
  });

  test('update clears category only when requested', () async {
    final adapter = FakeResponderAdapter.json(_learningJson());
    final repo = LearningsRepository(buildFakeDio(adapter));

    await repo.update(_learningId, const LearningUpdate(clearCategory: true));

    expect(adapter.requests.single.data, {'category': null});
  });

  test(
    'create sends a title-only learning and parses a null takeaway',
    () async {
      final adapter = FakeResponderAdapter.json({
        ..._learningJson(),
        'takeaway': null,
      });
      final repo = LearningsRepository(buildFakeDio(adapter));

      final learning = await repo.create(
        const LearningCreate(title: 'Just this'),
      );

      expect(adapter.requests.single.json, {
        'title': 'Just this',
        'takeaway': null,
        'category': null,
        'publishing_type': null,
      });
      expect(learning.takeaway, isNull);
    },
  );

  test('update clears takeaway and category when requested', () async {
    final adapter = FakeResponderAdapter.json(_learningJson());
    final repo = LearningsRepository(buildFakeDio(adapter));

    await repo.update(
      _learningId,
      const LearningUpdate(
        title: 'Renamed',
        clearTakeaway: true,
        clearCategory: true,
      ),
    );

    expect(adapter.requests.single.data, {
      'title': 'Renamed',
      'takeaway': null,
      'category': null,
    });
  });

  test('categories reads the current user category list', () async {
    final adapter = FakeResponderAdapter.json({
      'items': ['Focus', 'Health'],
    });
    final repo = LearningsRepository(buildFakeDio(adapter));

    expect(await repo.categories(), ['Focus', 'Health']);
    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/learnings/me/categories');
  });

  test('delete calls the learning endpoint', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = LearningsRepository(buildFakeDio(adapter));

    await repo.delete(_learningId);

    expect(adapter.requests.single.method, 'DELETE');
    expect(adapter.requests.single.path, '/learnings/$_learningId');
  });
}
