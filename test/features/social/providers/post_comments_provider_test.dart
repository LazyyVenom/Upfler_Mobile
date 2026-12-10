import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_provider.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../support/comment_test_support.dart';
import '../support/social_test_support.dart';

ProviderContainer _container(FakeResponderAdapter adapter) {
  return ProviderContainer.test(
    overrides: [
      analyticsProvider.overrideWithValue(FakeAnalytics()),
      socialRepositoryProvider.overrideWithValue(
        SocialRepository(buildFakeDio(adapter)),
      ),
      currentUsernameProvider.overrideWithValue(demoUsername),
    ],
  );
}

Future<PostCommentsNotifier> _loaded(ProviderContainer container) async {
  container.listen(postCommentsProvider('post-1'), (_, _) {});
  final notifier = container.read(postCommentsProvider('post-1').notifier);
  await notifier.load();
  return notifier;
}

void main() {
  test('loads the first page oldest first', () async {
    final adapter = FakeResponderAdapter((options) {
      return (
        200,
        commentPageJson([
          commentJson(id: 'c1'),
          commentJson(id: 'c2'),
        ], total: 2),
      );
    });
    final container = _container(adapter);
    await _loaded(container);

    final state = container.read(postCommentsProvider('post-1'));
    expect(state.items.map((c) => c.id), ['c1', 'c2']);
    expect(state.total, 2);
    expect(state.hasMore, isFalse);
    expect(adapter.requests.last.uri.queryParameters, {
      'page': '1',
      'size': '$commentsPageSize',
    });
  });

  test('load more appends the next page before local comments', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, commentJson(id: 'mine', username: demoUsername));
      }
      final page = options.queryParameters['page'];
      if (page == 2) {
        return (
          200,
          commentPageJson([
            commentJson(id: 'c3'),
            commentJson(id: 'mine', username: demoUsername),
          ], total: 4),
        );
      }
      return (
        200,
        commentPageJson([
          commentJson(id: 'c1'),
          commentJson(id: 'c2'),
        ], total: 3),
      );
    });
    final container = _container(adapter);
    final notifier = await _loaded(container);

    await notifier.add('Hello');
    expect(
      container.read(postCommentsProvider('post-1')).items.map((c) => c.id),
      ['c1', 'c2', 'mine'],
    );

    await notifier.loadMore();
    final state = container.read(postCommentsProvider('post-1'));
    expect(state.items.map((c) => c.id), ['c1', 'c2', 'c3', 'mine']);
    expect(state.total, 4);
    expect(state.hasMore, isFalse);
  });

  test('add and remove keep the post comment count in sync', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/social/posts/post-1') {
        return (200, postJson(id: 'post-1'));
      }
      if (options.method == 'POST') {
        return (201, commentJson(id: 'mine', username: demoUsername));
      }
      if (options.method == 'DELETE') return (204, null);
      return (200, commentPageJson([commentJson(id: 'c1')], total: 1));
    });
    final container = _container(adapter);
    await container.read(socialFeedProvider.notifier).fetchPost('post-1');
    final notifier = await _loaded(container);
    int count() =>
        container.read(socialFeedProvider).currentPost!.commentsCount;

    expect(count(), 1);
    await notifier.add('  Hello  ');
    expect(adapter.requests.last.json, {'content': 'Hello'});
    expect(count(), 2);

    await notifier.remove('mine');
    expect(adapter.requests.last.uri.path, '/social/comments/mine');
    expect(count(), 1);
    expect(
      container.read(postCommentsProvider('post-1')).items.map((c) => c.id),
      ['c1'],
    );
  });

  test('a failed delete restores the comment', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (500, {'detail': 'boom'});
      return (
        200,
        commentPageJson([commentJson(id: 'c1'), commentJson(id: 'c2')]),
      );
    });
    final container = _container(adapter);
    final notifier = await _loaded(container);

    await expectLater(notifier.remove('c1'), throwsA(anything));

    final state = container.read(postCommentsProvider('post-1'));
    expect(state.items.map((c) => c.id), ['c1', 'c2']);
    expect(state.total, 2);
  });

  test('removeAuthor drops that author\'s comments', () async {
    final adapter = FakeResponderAdapter((options) {
      return (
        200,
        commentPageJson([
          commentJson(id: 'c1', username: 'troll'),
          commentJson(id: 'c2'),
        ]),
      );
    });
    final container = _container(adapter);
    final notifier = await _loaded(container);

    notifier.removeAuthor('TROLL');

    final state = container.read(postCommentsProvider('post-1'));
    expect(state.items.map((c) => c.id), ['c2']);
    expect(state.total, 1);
  });
}
