import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/providers/template_bookmarks_provider.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../social/support/social_test_support.dart';

Map<String, dynamic> _item(String targetId) => {
  'id': 'bm-$targetId',
  'target_type': 'HABIT_TEMPLATE',
  'target_id': targetId,
  'created_at': '2026-10-12T08:30:00Z',
  'title': 'Template $targetId',
  'content': null,
  'author': null,
  'category_name': 'Fitness',
};

ProviderContainer _container(FakeResponderAdapter adapter) {
  final container = ProviderContainer(
    overrides: [
      bookmarksRepositoryProvider.overrideWithValue(
        BookmarksRepository(buildFakeDio(adapter)),
      ),
      currentUsernameProvider.overrideWithValue(demoUsername),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('load reads every page of saved templates', () async {
    final adapter = FakeResponderAdapter((options) {
      final page = options.queryParameters['page'];
      if (page == 1) {
        return (200, pageJson([_item('t1')], total: 2, size: 1));
      }
      return (200, pageJson([_item('t2')], total: 2, page: 2, size: 1));
    });
    final container = _container(adapter);
    await container.read(templateBookmarksProvider.notifier).load();

    final state = container.read(templateBookmarksProvider);
    expect(state.loaded, isTrue);
    expect(state.ids, {'t1', 't2'});
    expect(adapter.requests.first.queryParameters['type'], 'HABIT_TEMPLATE');
  });

  test('toggle saves then removes a template', () async {
    final adapter = FakeResponderAdapter(
      (options) =>
          options.method == 'GET' ? (200, pageJson(<Object>[])) : (200, null),
    );
    final container = _container(adapter);
    final notifier = container.read(templateBookmarksProvider.notifier);
    await notifier.load();

    await notifier.toggle('t9');
    expect(container.read(templateBookmarksProvider).isSaved('t9'), isTrue);
    expect(adapter.requests.last.method, 'PUT');
    expect(adapter.requests.last.path, '/bookmarks/HABIT_TEMPLATE/t9');

    await notifier.toggle('t9');
    expect(container.read(templateBookmarksProvider).isSaved('t9'), isFalse);
    expect(adapter.requests.last.method, 'DELETE');
  });

  test('toggle rolls back and rethrows when the request fails', () async {
    final adapter = FakeResponderAdapter(
      (options) => options.method == 'GET'
          ? (200, pageJson(<Object>[]))
          : (500, {'detail': 'nope'}),
    );
    final container = _container(adapter);
    final notifier = container.read(templateBookmarksProvider.notifier);
    await notifier.load();

    await expectLater(notifier.toggle('t3'), throwsA(isA<DioException>()));
    expect(container.read(templateBookmarksProvider).isSaved('t3'), isFalse);
  });
}
