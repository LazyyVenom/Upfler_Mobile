import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/comment_test_support.dart';
import '../support/social_test_support.dart';

FakeResponderAdapter _adapter({
  int? postStatus,
  List<Map<String, dynamic>> comments = const [],
}) {
  final stored = [...comments];
  return FakeResponderAdapter((options) {
    if (options.path == '/social/posts/post-1/comments') {
      if (options.method == 'POST') {
        final content = (options.data as Map)['content'] as String;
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
      return (200, commentPageJson(stored));
    }
    if (options.method == 'DELETE' &&
        options.path.startsWith('/social/comments/')) {
      return (204, null);
    }
    if (options.path == '/social/posts/post-1') {
      return postStatus != null
          ? (postStatus, {'detail': 'Post not found'})
          : (200, postJson(id: 'post-1', content: 'Deep work'));
    }
    if (options.path == '/social/users/ada/posts') {
      return (200, pageJson([postJson(id: 'post-2', title: 'Earlier win')]));
    }
    return (200, null);
  });
}

void main() {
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

  testWidgets('signed out shows login actions and no bookmark control', (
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

    await tester.tap(find.text('Log In'));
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
    expect(find.text('Go to UpFler'), findsOneWidget);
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
  });
}
