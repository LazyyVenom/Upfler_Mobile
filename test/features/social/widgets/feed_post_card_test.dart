import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/social/widgets/post_markdown_body.dart';
import 'package:upfler_mobile/features/social/widgets/user_feed.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

Future<void> _pumpCard(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  required FeedPost post,
  bool signedIn = true,
  bool isDetail = false,
  VoidCallback? onRemoved,
  List<Override> overrides = const [],
}) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    signedIn: signedIn,
    extraOverrides: overrides,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: ListView(
            children: [
              FeedPostCard(
                post: post,
                isDetail: isDetail,
                onRemoved: onRemoved,
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

FeedPost _post({String username = 'ada', String? title}) =>
    FeedPost.fromJson(postJson(username: username, title: title));

void main() {
  testWidgets('renders the author, title, markdown body and counts', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(
      tester,
      adapter: adapter,
      post: _post(title: 'Week 3'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('Week 3'), findsOneWidget);
    expect(find.text('Hit my reading goal.'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('reacting while signed in posts the reaction type', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (
          200,
          {
            'post_id': 'post-1',
            'reaction_type': 'FIRE',
            'is_active': false,
            'reactions': {'fire': 1, 'clap': 0, 'rocket': 0, 'inspired': 1},
            'user_reactions': {
              'fire': false,
              'clap': false,
              'rocket': false,
              'inspired': false,
            },
          },
        );
      }
      return (200, pageJson([postJson()]));
    });
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(body: UserFeed()),
        ),
      ],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    final request = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect(request.path, '/social/posts/post-1/react');
    expect(request.data, {'reaction_type': 'FIRE'});
    expect(find.text('1'), findsNWidgets(2));
  });

  testWidgets('signed out hides bookmarking and sends reactions to login', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(tester, adapter: adapter, post: _post(), signedIn: false);
    await tester.pumpAndSettle();

    expect(find.byTooltip('Save post'), findsNothing);
    expect(find.byTooltip('Copy link'), findsOneWidget);

    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    expect(find.text('LOGIN PAGE'), findsOneWidget);
    expect(adapter.requests, isEmpty);
  });

  testWidgets('tapping the handle opens the author profile', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(tester, adapter: adapter, post: _post());
    await tester.pumpAndSettle();

    await tester.tap(find.text('@ada'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada'), findsOneWidget);
  });

  testWidgets('tapping the body opens the post unless it is the detail view', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(tester, adapter: adapter, post: _post());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hit my reading goal.'));
    await tester.pumpAndSettle();
    expect(find.text('POST post-1'), findsOneWidget);
  });

  testWidgets('the comment count opens the post', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    final post = _post().copyWith(commentsCount: 3);
    await _pumpCard(tester, adapter: adapter, post: post);
    await tester.pumpAndSettle();

    final button = find.byKey(const ValueKey('post-comments-button'));
    expect(
      find.descendant(of: button, matching: find.text('3')),
      findsOneWidget,
    );
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('POST post-1'), findsOneWidget);
  });

  testWidgets('detail view does not navigate on body tap', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(tester, adapter: adapter, post: _post(), isDetail: true);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hit my reading goal.'));
    await tester.pumpAndSettle();
    expect(find.text('POST post-1'), findsNothing);
  });

  testWidgets('tapping the timestamp opens the post', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(
      tester,
      adapter: adapter,
      post: _post(),
      overrides: [
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 10, 14, 11)),
      ],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining(' ago'));
    await tester.pumpAndSettle();
    expect(find.text('POST post-1'), findsOneWidget);
  });

  testWidgets('feed list opens the post when the body is tapped', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([postJson(content: 'Feed body tap')])),
    );
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(body: UserFeed()),
        ),
      ],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Feed body tap'));
    await tester.pumpAndSettle();
    expect(find.text('POST post-1'), findsOneWidget);
  });

  testWidgets('timestamp is formatted from the injected clock', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(
      tester,
      adapter: adapter,
      post: _post(),
      overrides: [
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 10, 14, 11)),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.text('2h ago'), findsOneWidget);
  });

  testWidgets('author deletes their post after confirming', (tester) async {
    var deleted = false;
    final adapter = FakeResponderAdapter(
      (options) => options.method == 'DELETE' ? (204, null) : (200, null),
    );
    await _pumpCard(
      tester,
      adapter: adapter,
      post: _post(username: 'demo'),
      onRemoved: () => deleted = true,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Delete post'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this post?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(adapter.requests.single.method, 'DELETE');
    expect(adapter.requests.single.path, '/social/posts/post-1');
    expect(deleted, isTrue);
  });

  testWidgets('non-authors do not see the delete control', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, null));
    await _pumpCard(tester, adapter: adapter, post: _post());
    await tester.pumpAndSettle();

    expect(find.byTooltip('Delete post'), findsNothing);
  });

  testWidgets('blank content renders no markdown body', (tester) async {
    await _pumpCard(
      tester,
      adapter: FakeResponderAdapter((_) => (200, null)),
      post: FeedPost.fromJson(
        postJson(
          content: '',
          attachments: [
            attachmentJson(
              type: 'HABIT_LOG',
              snapshot: {'habit_id': 'h1', 'habit_name': 'Read'},
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(PostMarkdownBody), findsNothing);
    expect(find.text('Read'), findsWidgets);
  });

  testWidgets('title-only post shows the title without a body', (tester) async {
    await _pumpCard(
      tester,
      adapter: FakeResponderAdapter((_) => (200, null)),
      post: FeedPost.fromJson(postJson(title: 'Week 3', content: '  ')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Week 3'), findsOneWidget);
    expect(find.byType(PostMarkdownBody), findsNothing);
  });
}
