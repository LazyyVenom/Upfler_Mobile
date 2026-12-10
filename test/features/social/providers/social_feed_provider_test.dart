import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

ProviderContainer _container(
  FakeResponderAdapter adapter, {
  FakeAnalytics? analytics,
}) {
  final dio = buildFakeDio(adapter);
  return ProviderContainer.test(
    overrides: [
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
      socialRepositoryProvider.overrideWithValue(SocialRepository(dio)),
      bookmarksRepositoryProvider.overrideWithValue(BookmarksRepository(dio)),
      currentUsernameProvider.overrideWithValue(demoUsername),
    ],
  );
}

Map<String, dynamic> _reactionJson({
  required String type,
  required Map<String, int> reactions,
  required Map<String, bool> userReactions,
}) {
  return {
    'post_id': 'post-1',
    'reaction_type': type,
    'is_active': true,
    'reactions': reactions,
    'user_reactions': userReactions,
  };
}

void main() {
  test('fetchFeed requests the selected filter and stores the page', () async {
    final adapter = FakeResponderAdapter((options) {
      return (200, pageJson([postJson(id: 'a'), postJson(id: 'b')], total: 3));
    });
    final container = _container(adapter);
    await container.read(socialFeedProvider.notifier).fetchFeed();

    final state = container.read(socialFeedProvider);
    expect(state.posts.map((p) => p.id), ['a', 'b']);
    expect(state.total, 3);
    expect(state.loading, isFalse);
    expect(adapter.requests.single.queryParameters, {
      'filter': 'all',
      'page': 1,
      'size': 20,
    });
  });

  test('setFilter resets the feed and fetches the new filter', () async {
    final adapter = FakeResponderAdapter(
      (options) => (200, pageJson([postJson(id: 'mine')])),
    );
    final container = _container(adapter);
    await container
        .read(socialFeedProvider.notifier)
        .setFilter(FeedFilter.myLogs);

    expect(container.read(socialFeedProvider).filter, FeedFilter.myLogs);
    expect(adapter.requests.single.queryParameters['filter'], 'my_logs');
  });

  test('loadMore appends new posts once', () async {
    final firstPage = [for (var i = 0; i < 20; i++) postJson(id: 'p$i')];
    final adapter = FakeResponderAdapter((options) {
      if (options.queryParameters['page'] == 1) {
        return (200, pageJson(firstPage, total: 21));
      }
      return (
        200,
        pageJson(
          [postJson(id: 'p19'), postJson(id: 'tail')],
          total: 21,
          page: 2,
        ),
      );
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();
    await notifier.loadMore();

    final ids = container
        .read(socialFeedProvider)
        .posts
        .map((p) => p.id)
        .toList();
    expect(ids.length, 21);
    expect(ids.last, 'tail');
    expect(adapter.requests.last.queryParameters['page'], 2);
  });

  test('toggleReaction applies the server result', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (
          200,
          pageJson([
            postJson(userReactions: {'fire': true}),
          ]),
        );
      }
      return (
        200,
        _reactionJson(
          type: 'CLAP',
          reactions: {'fire': 1, 'clap': 1, 'rocket': 0, 'inspired': 1},
          userReactions: {
            'fire': false,
            'clap': true,
            'rocket': false,
            'inspired': false,
          },
        ),
      );
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();
    await notifier.toggleReaction('post-1', ReactionType.clap);

    final post = container.read(socialFeedProvider).posts.single;
    expect(post.reactions.fire, 1);
    expect(post.reactions.clap, 1);
    expect(post.userReactions.clap, isTrue);
    expect(post.userReactions.fire, isFalse);
    final reactRequest = adapter.requests.last;
    expect(reactRequest.method, 'POST');
    expect(reactRequest.path, '/social/posts/post-1/react');
    expect(reactRequest.data, {'reaction_type': 'CLAP'});
  });

  test('toggleReaction rolls back and rethrows on failure', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (200, pageJson([postJson()]));
      }
      return (500, {'detail': 'boom'});
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();
    final before = container.read(socialFeedProvider).posts.single;

    await expectLater(
      notifier.toggleReaction('post-1', ReactionType.fire),
      throwsA(isA<DioException>()),
    );
    final after = container.read(socialFeedProvider).posts.single;
    expect(after.reactions.fire, before.reactions.fire);
    expect(after.userReactions.fire, before.userReactions.fire);
  });

  test('toggleBookmark saves the post and rolls back on failure', () async {
    var fail = false;
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (200, pageJson([postJson()]));
      }
      return fail ? (500, {'detail': 'nope'}) : (200, null);
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();

    await notifier.toggleBookmark('post-1');
    expect(
      container.read(socialFeedProvider).posts.single.isBookmarked,
      isTrue,
    );
    expect(adapter.requests.last.method, 'PUT');
    expect(adapter.requests.last.path, '/bookmarks/POST/post-1');

    fail = true;
    await expectLater(
      notifier.toggleBookmark('post-1'),
      throwsA(isA<DioException>()),
    );
    expect(
      container.read(socialFeedProvider).posts.single.isBookmarked,
      isTrue,
    );
  });

  test('deletePost removes the post and restores it on failure', () async {
    var fail = false;
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (200, pageJson([postJson(id: 'a'), postJson(id: 'b')]));
      }
      return fail ? (500, {'detail': 'nope'}) : (204, null);
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();

    await notifier.deletePost('a');
    final afterDelete = container.read(socialFeedProvider);
    expect(afterDelete.posts.map((p) => p.id), ['b']);
    expect(afterDelete.total, 1);

    fail = true;
    await expectLater(notifier.deletePost('b'), throwsA(isA<DioException>()));
    expect(container.read(socialFeedProvider).posts.map((p) => p.id), ['b']);
  });

  test('deleting an own post lowers the profile post count', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (
          200,
          pageJson([
            postJson(id: 'a', username: demoUsername),
            postJson(id: 'b', username: demoUsername),
          ], total: 7),
        );
      }
      return (204, null);
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchUserPosts(demoUsername, size: 10);
    int? count() => notifier.fullUserPostsTotal(
      container.read(socialFeedProvider),
      demoUsername,
    );
    expect(count(), 7);

    await notifier.deletePost('a');
    expect(count(), 6);
    expect(container.read(socialFeedProvider).userPosts.map((p) => p.id), [
      'b',
    ]);

    await notifier.deletePost('missing');
    expect(count(), 6);
  });

  test('addPost prepends the created post', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (200, pageJson([postJson(id: 'a')]));
      }
      return (200, postJson(id: 'new', content: 'Fresh'));
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();
    await notifier.addPost(
      const CreatePostRequest(
        content: 'Fresh',
        publishingType: PublishingType.public,
      ),
    );

    final state = container.read(socialFeedProvider);
    expect(state.posts.map((p) => p.id), ['new', 'a']);
    expect(state.total, 2);
    final body = adapter.requests.last.data as Map<String, dynamic>;
    expect(body['content'], 'Fresh');
    expect(body['publishing_type'], 'PUBLIC');
    expect(body['attachments'], isEmpty);
  });

  test(
    'publishing keeps the new post on top when a feed load is in flight',
    () async {
      final stale = Completer<(int, Object?)>();
      var feedCalls = 0;
      final adapter = FakeResponderAdapter((options) {
        if (options.method == 'POST') {
          return (200, postJson(id: 'new', content: 'Fresh'));
        }
        feedCalls++;
        if (feedCalls == 1) return stale.future;
        return (
          200,
          pageJson([postJson(id: 'new', content: 'Fresh'), postJson(id: 'a')]),
        );
      });
      final container = _container(adapter);
      final notifier = container.read(socialFeedProvider.notifier);
      final initial = notifier.fetchFeed();
      await notifier.addPost(
        const CreatePostRequest(
          content: 'Fresh',
          publishingType: PublishingType.public,
        ),
      );
      stale.complete((200, pageJson([postJson(id: 'a')])));
      await initial;
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final state = container.read(socialFeedProvider);
      expect(state.posts.map((p) => p.id), ['new', 'a']);
      expect(state.loading, isFalse);
    },
  );

  test(
    'addPost tracks post_created and learning_created for a new learning',
    () async {
      final analytics = FakeAnalytics();
      final adapter = FakeResponderAdapter(
        (options) => (200, postJson(id: 'new', content: 'Fresh')),
      );
      final container = _container(adapter, analytics: analytics);
      await container
          .read(socialFeedProvider.notifier)
          .addPost(
            const CreatePostRequest(
              content: 'Fresh',
              publishingType: PublishingType.friends,
              attachments: [
                CreateAttachmentRequest(
                  attachmentType: AttachmentType.learning,
                  newLearning: NewLearningRequest(title: 't', takeaway: 'k'),
                ),
                CreateAttachmentRequest(
                  attachmentType: AttachmentType.learning,
                  learningId: 'existing',
                ),
              ],
            ),
          );

      expect(analytics.events, hasLength(2));
      expect(analytics.events.first.name, 'post_created');
      expect(analytics.events.first.properties, {
        'has_attachment': true,
        'attachment_count': 2,
        'publishing_type': 'friends',
      });
      expect(analytics.events.last.name, 'learning_created');
      expect(analytics.events.last.properties, {'source': 'post'});
    },
  );

  test('a failed addPost tracks nothing', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter(
      (options) => (500, {'detail': 'boom'}),
    );
    final container = _container(adapter, analytics: analytics);

    await expectLater(
      container
          .read(socialFeedProvider.notifier)
          .addPost(
            const CreatePostRequest(
              content: 'Fresh',
              publishingType: PublishingType.public,
            ),
          ),
      throwsA(anything),
    );

    expect(analytics.events, isEmpty);
  });
}
