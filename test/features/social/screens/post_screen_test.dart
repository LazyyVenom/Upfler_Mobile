import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

FakeResponderAdapter _adapter({int? postStatus}) {
  return FakeResponderAdapter((options) {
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
}
