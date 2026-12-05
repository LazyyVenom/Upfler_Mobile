import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/moderation/screens/blocked_users_screen.dart';
import 'package:upfler_mobile/features/moderation/utils/moderation_actions.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/social/widgets/user_feed.dart';

import '../../support/fake_responder_adapter.dart';
import '../social/support/social_test_support.dart';

(int, Object?) _respond(RequestOptions options) {
  final path = options.path;
  if (path == '/social/feed') {
    return (
      200,
      pageJson([
        postJson(id: 'a', username: 'ada', content: 'Ada post'),
        postJson(id: 'b', username: 'bob', name: 'Bob B', content: 'Bob post'),
      ]),
    );
  }
  if (path == '/notifications') return (200, pageJson(<Object>[]));
  if (path == '/notifications/unread-count') return (200, {'count': 0});
  if (path == '/users/me/blocks') {
    return (
      200,
      pageJson([
        {
          'username': 'ada',
          'name': 'Ada Lovelace',
          'avatar_url': null,
          'blocked_at': '2026-12-01T10:00:00Z',
        },
      ]),
    );
  }
  return (204, null);
}

Future<void> _pumpCard(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  String username = 'ada',
  bool signedIn = true,
  VoidCallback? onRemoved,
}) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    signedIn: signedIn,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: ListView(
            children: [
              FeedPostCard(
                post: FeedPost.fromJson(postJson(username: username)),
                onRemoved: onRemoved,
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('More options'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('post menu is shown to signed-in non-authors', (tester) async {
    await _pumpCard(tester, FakeResponderAdapter(_respond));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('post-more')), findsOneWidget);
  });

  testWidgets('post menu is hidden on your own post', (tester) async {
    await _pumpCard(
      tester,
      FakeResponderAdapter(_respond),
      username: demoUsername,
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('post-more')), findsNothing);
  });

  testWidgets('post menu is hidden when signed out', (tester) async {
    await _pumpCard(tester, FakeResponderAdapter(_respond), signedIn: false);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('post-more')), findsNothing);
  });

  testWidgets('reporting a post sends the reason and details', (tester) async {
    final adapter = FakeResponderAdapter(_respond);
    await _pumpCard(tester, adapter);
    await tester.pumpAndSettle();

    await _openMenu(tester);
    await tester.tap(find.text('Report post'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('report-submit')));
    await tester.pumpAndSettle();
    expect(adapter.requests, isEmpty);

    await tester.tap(find.byKey(const ValueKey('report-reason-harassment')));
    await tester.enterText(
      find.descendant(
        of: find.byKey(const ValueKey('report-details')),
        matching: find.byType(EditableText),
      ),
      '  mean replies ',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('report-submit')));
    await tester.pumpAndSettle();

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/social/posts/post-1/report');
    expect(request.json, {'reason': 'HARASSMENT', 'details': 'mean replies'});
    expect(find.text(reportThanksMessage), findsOneWidget);
  });

  testWidgets('a failed report keeps the sheet open with the error', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (_) => (400, {'detail': "You can't report your own post"}),
    );
    await _pumpCard(tester, adapter);
    await tester.pumpAndSettle();

    await _openMenu(tester);
    await tester.tap(find.text('Report post'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('report-reason-spam')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('report-submit')));
    await tester.pumpAndSettle();

    expect(find.text("You can't report your own post"), findsOneWidget);
    expect(find.text(reportThanksMessage), findsNothing);
  });

  testWidgets('blocking from the post menu confirms then blocks', (
    tester,
  ) async {
    var removed = false;
    final adapter = FakeResponderAdapter(_respond);
    await _pumpCard(tester, adapter, onRemoved: () => removed = true);
    await tester.pumpAndSettle();

    await _openMenu(tester);
    await tester.tap(find.text('Block @ada'));
    await tester.pumpAndSettle();
    expect(find.text('Block @ada?'), findsOneWidget);

    await tester.tap(find.text('Block'));
    await tester.pumpAndSettle();

    final block = adapter.requests.firstWhere(
      (r) => r.path == '/users/ada/block',
    );
    expect(block.method, 'POST');
    expect(removed, isTrue);
    expect(find.text('Blocked @ada'), findsOneWidget);
  });

  testWidgets('cancelling the block confirmation sends nothing', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(_respond);
    await _pumpCard(tester, adapter);
    await tester.pumpAndSettle();

    await _openMenu(tester);
    await tester.tap(find.text('Block @ada'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(adapter.requests, isEmpty);
  });

  testWidgets("blocked author's posts disappear from the feed immediately", (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(_respond);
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
    expect(find.text('Ada post'), findsOneWidget);
    expect(find.text('Bob post'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('More options').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Block @ada'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Block'));
    await tester.pumpAndSettle();

    expect(find.text('Ada post'), findsNothing);
    expect(find.text('Bob post'), findsOneWidget);
  });

  testWidgets('blocked users list unblocks a user', (tester) async {
    final adapter = FakeResponderAdapter(_respond);
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BlockedUsersScreen(),
        ),
      ],
    );
    await tester.pumpAndSettle();
    expect(find.text('Ada Lovelace'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('unblock-ada')));
    await tester.pumpAndSettle();

    final unblock = adapter.requests.last;
    expect(unblock.method, 'DELETE');
    expect(unblock.path, '/users/ada/block');
    expect(find.text('Ada Lovelace'), findsNothing);
    expect(find.text("You haven't blocked anyone"), findsOneWidget);
    expect(find.text('Unblocked @ada'), findsOneWidget);
  });

  testWidgets('a failed unblock restores the row', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (500, {'detail': 'nope'});
      return _respond(options);
    });
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BlockedUsersScreen(),
        ),
      ],
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('unblock-ada')));
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsOneWidget);
  });

  testWidgets('empty blocked list shows the empty state', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, pageJson(<Object>[])));
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BlockedUsersScreen(),
        ),
      ],
    );
    await tester.pumpAndSettle();
    expect(find.text("You haven't blocked anyone"), findsOneWidget);
  });
}
