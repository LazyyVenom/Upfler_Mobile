import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/models/publishing_type.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';

import '../../../support/fake_stream_adapter.dart';

Map<String, dynamic> _postJson({
  String id = '6f1c2a3e-0000-4000-8000-000000000001',
}) {
  return {
    'id': id,
    'user_id': '11111111-0000-4000-8000-000000000001',
    'title': 'Week 3 streak',
    'content': 'Hit my reading goal again.',
    'publishing_type': 'PUBLIC',
    'created_at': '2026-10-12T08:30:00Z',
    'updated_at': null,
    'attachments': [
      {
        'id': 'a0000000-0000-4000-8000-000000000001',
        'attachment_type': 'HABIT_LOG',
        'habit_log_id': '22222222-0000-4000-8000-000000000001',
        'learning_id': null,
        'goal_id': null,
        'task_id': null,
        'snapshot_data': {
          'habit_id': '33333333-0000-4000-8000-000000000001',
          'habit_name': 'Read',
          'logged_value': 20.0,
          'target_value': 30.0,
          'unit': 'pages',
          'streak_days': 4,
          'date': '2026-10-12',
        },
        'created_at': '2026-10-12T08:30:00Z',
      },
      {
        'id': 'a0000000-0000-4000-8000-000000000002',
        'attachment_type': 'LEARNING',
        'habit_log_id': null,
        'learning_id': '44444444-0000-4000-8000-000000000001',
        'goal_id': null,
        'task_id': null,
        'snapshot_data': {
          'title': 'Small steps compound',
          'takeaway': 'Consistency beats intensity.',
          'category': 'Mindset',
        },
        'created_at': '2026-10-12T08:30:00Z',
      },
      {
        'id': 'a0000000-0000-4000-8000-000000000003',
        'attachment_type': 'GOAL',
        'habit_log_id': null,
        'learning_id': null,
        'goal_id': '55555555-0000-4000-8000-000000000001',
        'task_id': null,
        'snapshot_data': {
          'goal_id': '55555555-0000-4000-8000-000000000001',
          'title': 'Finish the book',
        },
        'created_at': '2026-10-12T08:30:00Z',
      },
      {
        'id': 'a0000000-0000-4000-8000-000000000004',
        'attachment_type': 'TASK',
        'habit_log_id': null,
        'learning_id': null,
        'goal_id': null,
        'task_id': '66666666-0000-4000-8000-000000000001',
        'snapshot_data': {
          'task_id': '66666666-0000-4000-8000-000000000001',
          'title': 'Write weekly review',
          'completed': true,
        },
        'created_at': '2026-10-12T08:30:00Z',
      },
    ],
    'author': {
      'username': 'asha',
      'name': 'Asha Rao',
      'avatar_url': null,
      'level': 7,
      'tier_name': 'Rising',
    },
    'reactions': {'fire': 3, 'clap': 1, 'rocket': 0, 'inspired': 2},
    'user_reactions': {
      'fire': true,
      'clap': false,
      'rocket': false,
      'inspired': false,
    },
    'is_bookmarked': true,
  };
}

void main() {
  group('SocialRepository', () {
    test('fetchFeed sends filter, page and size and parses the page', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({
          'items': [_postJson()],
          'total': 41,
        }),
      );
      final repo = SocialRepository(fakeDio(adapter));

      final page = await repo.fetchFeed(
        filter: FeedFilter.following,
        page: 3,
        size: 20,
      );

      final req = adapter.requests.single;
      expect(req.options.method, 'GET');
      expect(req.options.uri.path, '/social/feed');
      expect(req.options.uri.queryParameters, {
        'filter': 'following',
        'page': '3',
        'size': '20',
      });
      expect(page.total, 41);
      expect(page.items, hasLength(1));
      final post = page.items.single;
      expect(post.id, '6f1c2a3e-0000-4000-8000-000000000001');
      expect(post.publishingType, PublishingType.public);
      expect(post.author.tierName, 'Rising');
      expect(post.author.level, 7);
      expect(post.author.avatarUrl, isNull);
      expect(post.reactions.fire, 3);
      expect(post.userReactions.fire, isTrue);
      expect(post.isBookmarked, isTrue);
    });

    test('fetchFeed defaults to the all filter, page 1 and size 20', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({'items': <Object>[], 'total': 0}),
      );
      final repo = SocialRepository(fakeDio(adapter));

      final page = await repo.fetchFeed();

      final req = adapter.requests.single;
      expect(req.options.uri.queryParameters, {
        'filter': 'all',
        'page': '1',
        'size': '20',
      });
      expect(page.items, isEmpty);
      expect(page.total, 0);
    });

    test('fetchFeed sends my_logs for the myLogs filter', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({'items': <Object>[], 'total': 0}),
      );
      final repo = SocialRepository(fakeDio(adapter));

      await repo.fetchFeed(filter: FeedFilter.myLogs);

      expect(
        adapter.requests.single.options.uri.queryParameters['filter'],
        'my_logs',
      );
    });

    test(
      'fetchUserPosts encodes the username and sends paging params',
      () async {
        final adapter = FakeStreamAdapter(
          body: jsonEncode({
            'items': [_postJson()],
            'total': 1,
          }),
        );
        final repo = SocialRepository(fakeDio(adapter));

        final page = await repo.fetchUserPosts('asha rao', page: 2, size: 10);

        final req = adapter.requests.single;
        expect(req.options.method, 'GET');
        expect(req.options.uri.path, '/social/users/asha%20rao/posts');
        expect(req.options.uri.queryParameters, {'page': '2', 'size': '10'});
        expect(page.items.single.author.username, 'asha');
      },
    );

    test('fetchUserPosts forwards exclude_post_id when provided', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({'items': <Object>[], 'total': 0}),
      );
      final repo = SocialRepository(fakeDio(adapter));

      await repo.fetchUserPosts(
        'asha',
        excludePostId: '6f1c2a3e-0000-4000-8000-000000000001',
      );

      expect(adapter.requests.single.options.uri.queryParameters, {
        'page': '1',
        'size': '20',
        'exclude_post_id': '6f1c2a3e-0000-4000-8000-000000000001',
      });
    });

    test(
      'fetchPost gets the post and parses every attachment snapshot kind',
      () async {
        final adapter = FakeStreamAdapter(body: jsonEncode(_postJson()));
        final repo = SocialRepository(fakeDio(adapter));

        final post = await repo.fetchPost(
          '6f1c2a3e-0000-4000-8000-000000000001',
        );

        final req = adapter.requests.single;
        expect(req.options.method, 'GET');
        expect(
          req.options.uri.path,
          '/social/posts/6f1c2a3e-0000-4000-8000-000000000001',
        );
        expect(post.attachments.map((a) => a.attachmentType), [
          AttachmentType.habitLog,
          AttachmentType.learning,
          AttachmentType.goal,
          AttachmentType.task,
        ]);
        final habit = post.attachments[0].snapshotData!;
        expect(habit.habitName, 'Read');
        expect(habit.loggedValue, 20.0);
        expect(habit.targetValue, 30.0);
        expect(habit.unit, 'pages');
        expect(habit.streakDays, 4);
        expect(habit.date, '2026-10-12');
        final learning = post.attachments[1].snapshotData!;
        expect(learning.title, 'Small steps compound');
        expect(learning.takeaway, 'Consistency beats intensity.');
        expect(learning.category, 'Mindset');
        expect(
          post.attachments[2].goalId,
          '55555555-0000-4000-8000-000000000001',
        );
        expect(post.attachments[2].snapshotData!.title, 'Finish the book');
        expect(post.attachments[3].snapshotData!.completed, isTrue);
      },
    );

    test(
      'createPost posts the request body and parses the created post',
      () async {
        final adapter = FakeStreamAdapter(body: jsonEncode(_postJson()));
        final repo = SocialRepository(fakeDio(adapter));

        final post = await repo.createPost(
          const CreatePostRequest(
            content: 'Hit my reading goal again.',
            publishingType: PublishingType.friends,
            attachments: [
              CreateAttachmentRequest(
                attachmentType: AttachmentType.learning,
                newLearning: NewLearningRequest(
                  title: 'Small steps compound',
                  takeaway: 'Consistency beats intensity.',
                ),
              ),
            ],
          ),
        );

        final req = adapter.requests.single;
        expect(req.options.method, 'POST');
        expect(req.options.uri.path, '/social/posts');
        expect(req.json, {
          'title': null,
          'content': 'Hit my reading goal again.',
          'publishing_type': 'FRIENDS',
          'attachments': [
            {
              'attachment_type': 'LEARNING',
              'habit_log_id': null,
              'learning_id': null,
              'goal_id': null,
              'task_id': null,
              'new_learning': {
                'title': 'Small steps compound',
                'takeaway': 'Consistency beats intensity.',
                'category': null,
              },
            },
          ],
        });
        expect(post.id, '6f1c2a3e-0000-4000-8000-000000000001');
      },
    );

    test('createPost defaults to a public post with no attachments', () async {
      final adapter = FakeStreamAdapter(body: jsonEncode(_postJson()));
      final repo = SocialRepository(fakeDio(adapter));

      await repo.createPost(const CreatePostRequest(content: 'Plain update'));

      expect(adapter.requests.single.json, {
        'title': null,
        'content': 'Plain update',
        'publishing_type': 'PUBLIC',
        'attachments': <Object>[],
      });
    });

    test('deletePost sends DELETE for the post', () async {
      final adapter = FakeStreamAdapter(statusCode: 204);
      final repo = SocialRepository(fakeDio(adapter));

      await repo.deletePost('6f1c2a3e-0000-4000-8000-000000000001');

      final req = adapter.requests.single;
      expect(req.options.method, 'DELETE');
      expect(
        req.options.uri.path,
        '/social/posts/6f1c2a3e-0000-4000-8000-000000000001',
      );
    });

    test(
      'toggleReaction posts the uppercase reaction and parses the response',
      () async {
        final adapter = FakeStreamAdapter(
          body: jsonEncode({
            'post_id': '6f1c2a3e-0000-4000-8000-000000000001',
            'reaction_type': 'FIRE',
            'is_active': true,
            'reactions': {'fire': 4, 'clap': 1, 'rocket': 0, 'inspired': 2},
            'user_reactions': {
              'fire': true,
              'clap': false,
              'rocket': false,
              'inspired': false,
            },
          }),
        );
        final repo = SocialRepository(fakeDio(adapter));

        final res = await repo.toggleReaction(
          '6f1c2a3e-0000-4000-8000-000000000001',
          ReactionType.fire,
        );

        final req = adapter.requests.single;
        expect(req.options.method, 'POST');
        expect(
          req.options.uri.path,
          '/social/posts/6f1c2a3e-0000-4000-8000-000000000001/react',
        );
        expect(req.json, {'reaction_type': 'FIRE'});
        expect(res.isActive, isTrue);
        expect(res.reactionType, ReactionType.fire);
        expect(res.reactions.fire, 4);
        expect(res.userReactions.fire, isTrue);
      },
    );
  });
}
