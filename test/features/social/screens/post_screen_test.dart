import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/screens/post_screen.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/comment_test_support.dart';
import '../support/social_test_support.dart';

FakeResponderAdapter _adapter({
  int? postStatus,
  List<Map<String, dynamic>> comments = const [],
  bool failDelete = false,
}) => FakeResponderAdapter(
  _responder(
    postStatus: postStatus,
    comments: comments,
    failDelete: failDelete,
  ),
);

FakeResponder _responder({
  int? postStatus,
  List<Map<String, dynamic>> comments = const [],
  bool failDelete = false,
}) {
  final stored = [...comments];
  final blocked = <String>{};
  return (options) {
    final blockPath = RegExp(r'^/users/(\w+)/block$').firstMatch(options.path);
    if (blockPath != null && options.method == 'POST') {
      blocked.add(blockPath[1]!);
      return (204, null);
    }
    if (options.path == '/social/posts/post-2/comments') {
      return (200, commentPageJson(const []));
    }
    if (options.path == '/social/posts/post-1/comments') {
      if (options.method == 'POST') {
        final content =
            (options.data as Map<String, dynamic>)['content'] as String;
        final created = commentJson(
          id: 'new-comment',
          username: demoUsername,
          name: 'Demo',
          content: content,
          mentions: const ['ada'],
          canDelete: true,
        );
        stored.add(created);
        return (201, created);
      }
      return (
        200,
        commentPageJson([
          for (final c in stored)
            if (!blocked.contains(
              (c['author'] as Map<String, dynamic>)['username'],
            ))
              c,
        ]),
      );
    }
    if (options.method == 'DELETE' &&
        options.path.startsWith('/social/comments/')) {
      return failDelete ? (500, {'detail': 'Server down'}) : (204, null);
    }
    if (options.path == '/social/posts/post-1') {
      return postStatus != null
          ? (postStatus, {'detail': 'Post not found'})
          : (200, postJson(id: 'post-1', content: 'Deep work'));
    }
    if (options.path == '/social/posts/post-2') {
      return (200, postJson(id: 'post-2', content: 'Second post'));
    }
    if (options.path.startsWith('/social/users/')) {
      return (200, pageJson([postJson(id: 'post-9', title: 'Earlier win')]));
    }
    if (options.path == '/notifications/unread-count') {
      return (200, {'count': 0});
    }
    if (options.path == '/notifications') {
      return (200, pageJson(const []));
    }
    return (200, null);
  };
}

void main() {
  for (final (query, focused) in [('?comment=1', true), ('', false)]) {
    testWidgets('comment box focus is $focused for "$query"', (tester) async {
      await pumpSocialApp(
        tester,
        adapter: _adapter(),
        location: '/p/post-1$query',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      expect(tester.testTextInput.isVisible, focused);
    });
  }

  testWidgets('shows the post and more from the same author', (tester) async {
    await pumpSocialApp(
      tester,
      adapter: _adapter(),
      location: '/p/post-1',
      routes: socialRoutes,
    );
    await tester.pumpAndSettle();

    expect(find.text('Post'), findsOneWidget);
    expect(find.text('Deep work'), findsOneWidget);
    expect(find.text('Earlier win'), findsOneWidget);
    expect(find.text('More from '), findsOneWidget);
  });

  testWidgets('signed out shows one sign-in action and no bookmark control', (
    tester,
  ) async {
    await pumpSocialApp(
      tester,
      adapter: _adapter(),
      location: '/p/post-1',
      routes: socialRoutes,
      signedIn: false,
    );
    await tester.pumpAndSettle();

    expect(find.text('Deep work'), findsOneWidget);
    expect(find.byTooltip('Save post'), findsNothing);

    await tester.tap(find.widgetWithText(UiButton, 'Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('LOGIN PAGE'), findsOneWidget);
  });

  testWidgets('a missing post shows the unavailable state', (tester) async {
    await pumpSocialApp(
      tester,
      adapter: _adapter(postStatus: 404),
      location: '/p/post-1',
      routes: socialRoutes,
      signedIn: false,
    );
    await tester.pumpAndSettle();

    expect(find.text('This post is not available'), findsOneWidget);
    expect(find.text('Go home'), findsOneWidget);
  });

  testWidgets('a missing post offers home when signed in', (tester) async {
    await pumpSocialApp(
      tester,
      adapter: _adapter(postStatus: 404),
      location: '/p/post-1',
      routes: socialRoutes,
    );
    await tester.pumpAndSettle();

    expect(find.text('This post is not available'), findsOneWidget);
    expect(find.text('Go home'), findsOneWidget);
  });

  group('comments', () {
    UiButton sendButton(WidgetTester tester) => tester.widget<UiButton>(
      find.descendant(
        of: find.byKey(const ValueKey('comment-send')),
        matching: find.byType(UiButton),
      ),
    );

    testWidgets('renders comments with their count', (tester) async {
      useTallSurface(tester);
      await pumpSocialApp(
        tester,
        adapter: _adapter(
          comments: [
            commentJson(id: 'c1', content: 'Congrats!'),
            commentJson(id: 'c2', username: 'cy', name: 'Cy', content: 'Wow'),
          ],
        ),
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      expect(find.text('Comments'), findsOneWidget);
      expect(find.text('Congrats!'), findsOneWidget);
      expect(find.text('Wow'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('post-comments-button')),
          matching: find.text('2'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('shows an empty state without comments', (tester) async {
      useTallSurface(tester);
      await pumpSocialApp(
        tester,
        adapter: _adapter(),
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      expect(find.text('No comments yet'), findsOneWidget);
    });

    testWidgets('the composer is disabled while blank and posts a comment', (
      tester,
    ) async {
      useTallSurface(tester);
      final adapter = _adapter();
      await pumpSocialApp(
        tester,
        adapter: adapter,
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      expect(sendButton(tester).onPressed, isNull);
      final input = find.descendant(
        of: find.byKey(const ValueKey('comment-input')),
        matching: find.byType(TextField),
      );
      await tester.enterText(input, '   ');
      await tester.pump();
      expect(sendButton(tester).onPressed, isNull);

      await tester.enterText(input, 'Nice work @ada');
      await tester.pump();
      expect(sendButton(tester).onPressed, isNotNull);

      await tester.tap(find.byKey(const ValueKey('comment-send')));
      await tester.pumpAndSettle();

      expect(adapter.requests.any((r) => r.method == 'POST'), isTrue);
      expect(find.text('Nice work @ada'), findsOneWidget);
      expect(tester.widget<TextField>(input).controller!.text, isEmpty);
      expect(find.text('No comments yet'), findsNothing);
    });

    testWidgets('delete shows only when allowed and removes the comment', (
      tester,
    ) async {
      useTallSurface(tester);
      final adapter = _adapter(
        comments: [
          commentJson(id: 'mine', username: demoUsername, canDelete: true),
          commentJson(id: 'theirs', content: 'Other'),
        ],
      );
      await pumpSocialApp(
        tester,
        adapter: adapter,
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('comment-delete-mine')), findsOneWidget);
      expect(find.byKey(const ValueKey('comment-delete-theirs')), findsNothing);
      expect(find.byKey(const ValueKey('comment-more-theirs')), findsOneWidget);
      expect(find.byKey(const ValueKey('comment-more-mine')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('comment-delete-mine')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(adapter.requests.last.method, 'DELETE');
      expect(adapter.requests.last.path, '/social/comments/mine');
      expect(find.byKey(const ValueKey('comment-delete-mine')), findsNothing);
      expect(find.text('Other'), findsOneWidget);
    });

    testWidgets('signed out sees comments and a sign in prompt', (
      tester,
    ) async {
      useTallSurface(tester);
      await pumpSocialApp(
        tester,
        adapter: _adapter(comments: [commentJson(content: 'Public reply')]),
        location: '/p/post-1',
        routes: socialRoutes,
        signedIn: false,
      );
      await tester.pumpAndSettle();

      expect(find.text('Public reply'), findsOneWidget);
      expect(find.byKey(const ValueKey('comment-input')), findsNothing);
      expect(
        find.byKey(const ValueKey('comment-more-comment-1')),
        findsNothing,
      );

      await tester.tap(find.text('Sign in to comment'));
      await tester.pumpAndSettle();
      expect(find.text('LOGIN PAGE'), findsOneWidget);
    });

    testWidgets('a failed delete restores the comment and shows a toast', (
      tester,
    ) async {
      useTallSurface(tester);
      await pumpSocialApp(
        tester,
        adapter: _adapter(
          failDelete: true,
          comments: [
            commentJson(id: 'mine', username: demoUsername, canDelete: true),
          ],
        ),
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('comment-delete-mine')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.text('Server down'), findsOneWidget);
      expect(find.byKey(const ValueKey('comment-delete-mine')), findsOneWidget);
    });

    testWidgets('blocking a commenter removes their comments', (tester) async {
      useTallSurface(tester);
      await pumpSocialApp(
        tester,
        adapter: _adapter(
          comments: [
            commentJson(id: 'bad', username: 'troll', content: 'Mean'),
            commentJson(id: 'ok', content: 'Kind'),
          ],
        ),
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('comment-more-bad')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Block @troll'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(UiButton, 'Block'));
      await tester.pumpAndSettle();

      expect(find.text('Mean'), findsNothing);
      expect(find.text('Kind'), findsOneWidget);
    });

    testWidgets('load more disappears once every comment is shown', (
      tester,
    ) async {
      useTallSurface(tester);
      final server = PagedCommentServer([
        for (var i = 0; i < 25; i++) commentJson(id: 'c$i', content: 'C$i'),
      ]);
      final base = _responder();
      await pumpSocialApp(
        tester,
        adapter: FakeResponderAdapter(
          (options) => options.path.endsWith('/comments')
              ? server.respond(options)
              : base(options),
        ),
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      expect(find.text('C24', skipOffstage: false), findsNothing);
      await tester.ensureVisible(find.text('Load more'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Load more'));
      await tester.pumpAndSettle();

      expect(find.text('C24', skipOffstage: false), findsOneWidget);
      expect(find.text('Load more', skipOffstage: false), findsNothing);
    });

    testWidgets('the send button uses an up arrow', (tester) async {
      await pumpSocialApp(
        tester,
        adapter: _adapter(),
        location: '/p/post-1',
        routes: socialRoutes,
      );
      await tester.pumpAndSettle();

      final icon = tester.widget<FaIcon>(
        find.descendant(
          of: find.byKey(const ValueKey('comment-send')),
          matching: find.byType(FaIcon),
        ),
      );
      expect(icon.icon?.codePoint, FontAwesomeIcons.arrowUp.codePoint);
    });
  });

  testWidgets('stacked post screens each keep their own post', (tester) async {
    useTallSurface(tester);
    await pumpSocialApp(
      tester,
      adapter: _adapter(),
      location: '/p/post-1',
      routes: socialRoutes,
    );
    await tester.pumpAndSettle();
    expect(find.text('Deep work'), findsOneWidget);

    final router = GoRouter.of(tester.element(find.byType(PostScreen)));
    unawaited(router.push('/p/post-2'));
    await tester.pumpAndSettle();
    expect(find.text('Second post'), findsOneWidget);

    router.pop();
    await tester.pumpAndSettle();

    expect(find.text('Deep work'), findsOneWidget);
    expect(find.byType(UiSkeletonPost), findsNothing);
  });
}
