import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_provider.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_state.dart';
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
    final server = PagedCommentServer([
      for (var i = 0; i < 25; i++) commentJson(id: 'c$i'),
    ]);
    final container = _container(server.adapter);
    final notifier = await _loaded(container);
    List<String> ids() => [
      for (final c in container.read(postCommentsProvider('post-1')).items)
        c.id,
    ];

    await notifier.add('Hello');
    expect(ids().last, 'new-1');
    expect(ids(), hasLength(21));

    await notifier.loadMore();
    final state = container.read(postCommentsProvider('post-1'));
    expect(ids(), [for (var i = 0; i < 25; i++) 'c$i', 'new-1']);
    expect(state.total, 26);
    expect(state.hasMore, isFalse);
  });

  test(
    'deleting then loading more leaves no gap and stops at the end',
    () async {
      final server = PagedCommentServer([
        for (var i = 0; i < 45; i++) commentJson(id: 'c$i'),
      ]);
      final container = _container(server.adapter);
      final notifier = await _loaded(container);
      PostCommentsState read() =>
          container.read(postCommentsProvider('post-1'));

      await notifier.remove('c3');
      await notifier.remove('c7');
      while (read().hasMore) {
        await notifier.loadMore();
      }

      expect(
        [for (final c in read().items) c.id],
        [
          for (var i = 0; i < 45; i++)
            if (i != 3 && i != 7) 'c$i',
        ],
      );
      expect(read().total, 43);
      expect(read().hasMore, isFalse);
      expect(
        server.adapter.requests.where((r) => r.method == 'GET'),
        hasLength(4),
      );
    },
  );

  test('an empty page stops paging', () async {
    final server = PagedCommentServer([
      for (var i = 0; i < 20; i++) commentJson(id: 'c$i'),
    ], reportedTotal: 30);
    final container = _container(server.adapter);
    final notifier = await _loaded(container);

    expect(container.read(postCommentsProvider('post-1')).hasMore, isTrue);
    await notifier.loadMore();

    final state = container.read(postCommentsProvider('post-1'));
    expect(state.hasMore, isFalse);
    expect(state.total, 20);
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
        container.read(socialFeedProvider).detailPosts['post-1']!.commentsCount;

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
}
