import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/feed/screens/feed_search_screen.dart';

import '../../support/fake_responder_adapter.dart';
import '../social/support/social_test_support.dart';

Map<String, dynamic> _person(String username, String name) => {
  'username': username,
  'name': name,
  'avatar_url': null,
  'bio': null,
  'xp_points': 0,
};

FakeResponderAdapter _adapter({
  int? followStatus,
  bool noResults = false,
  bool failPageTwoOnce = false,
}) {
  var failed = false;
  return FakeResponderAdapter((options) {
    if (options.method == 'POST' && options.path == '/social/posts/sp1/react') {
      return (
        200,
        {
          'post_id': 'sp1',
          'reaction_type': 'FIRE',
          'is_active': true,
          'reactions': {'fire': 3, 'clap': 0, 'rocket': 0, 'inspired': 1},
          'user_reactions': {
            'fire': true,
            'clap': false,
            'rocket': false,
            'inspired': false,
          },
        },
      );
    }
    if (options.method == 'DELETE' && options.path == '/social/posts/sp1') {
      return (204, null);
    }
    if (options.path == '/users/suggested') {
      return (
        200,
        pageJson([
          _person('demo', 'Demo'),
          _person('ada', 'Ada Lovelace'),
          _person('grace', 'Grace Hopper'),
        ]),
      );
    }
    if (options.path == '/social/feed') {
      final q = options.queryParameters['q'] as String?;
      if (q == 'none') return (200, pageJson([]));
      final page = options.queryParameters['page'] as int? ?? 1;
      if (failPageTwoOnce && page == 2 && !failed) {
        failed = true;
        return (500, {'detail': 'boom'});
      }
      return (
        200,
        pageJson(
          [postJson(id: 'sp$page', content: 'Match page $page')],
          total: 2,
          page: page,
        ),
      );
    }
    if (options.path == '/users') {
      return (
        200,
        pageJson(
          noResults
              ? []
              : [
                  {
                    'username': 'grace',
                    'first_name': 'Grace',
                    'last_name': 'Hopper',
                    'avatar_url': null,
                  },
                ],
        ),
      );
    }
    if (options.method == 'PUT' || options.method == 'DELETE') {
      return followStatus != null
          ? (followStatus, {'detail': 'Nope'})
          : (200, null);
    }
    return (200, null);
  });
}

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const FeedSearchScreen()),
    ],
  );
}

void main() {
  testWidgets('autofocuses the search field', (tester) async {
    await _pump(tester, _adapter());
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.autofocus, isTrue);
  });

  testWidgets('empty query lists suggested people without the viewer', (
    tester,
  ) async {
    await _pump(tester, _adapter());
    await tester.pumpAndSettle();

    expect(find.text('Suggested people'), findsOneWidget);
    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('@demo'), findsNothing);
  });

  testWidgets('following calls the follow endpoint and updates the button', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow').first);
    await tester.pumpAndSettle();

    final follow = adapter.requests.firstWhere((r) => r.method == 'PUT');
    expect(follow.path, '/users/me/following/ada');
    expect(find.text('Following'), findsOneWidget);
  });

  testWidgets('a failed follow rolls back and shows the error', (tester) async {
    await _pump(tester, _adapter(followStatus: 500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow').first);
    await tester.pumpAndSettle();

    expect(find.text('Nope'), findsOneWidget);
    expect(find.text('Following'), findsNothing);
    expect(find.text('Follow'), findsNWidgets(2));
  });

  testWidgets('typing searches people after a short pause', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'gr');
    await tester.pump(const Duration(milliseconds: 100));
    expect(adapter.requests.where((r) => r.path == '/users'), isEmpty);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    final search = adapter.requests.firstWhere((r) => r.path == '/users');
    expect(search.queryParameters['query'], 'gr');
    expect(find.text('Grace Hopper'), findsOneWidget);
    expect(find.text('Suggested people'), findsNothing);
  });

  testWidgets('shows an empty state when nobody matches', (tester) async {
    await _pump(tester, _adapter(noResults: true));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text('No people found'), findsOneWidget);
  });

  testWidgets('posts mode hints when empty and searches posts with q', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Posts'));
    await tester.pumpAndSettle();
    expect(find.text('Search posts by title or content'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'match');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    final feed = adapter.requests.firstWhere((r) => r.path == '/social/feed');
    expect(feed.queryParameters['q'], 'match');
    expect(find.text('Match page 1'), findsOneWidget);
  });

  testWidgets('posts mode shows an empty state for no matches', (tester) async {
    await _pump(tester, _adapter());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Posts'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'none');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text('No posts found'), findsOneWidget);
  });

  testWidgets('reacting to a search result updates the card', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Posts'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'match');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('a failed next page shows a retry row that recovers', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 300);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final adapter = _adapter(failPageTwoOnce: true);
    await _pump(tester, adapter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Posts'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'match');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(find.text('Could not search posts'), findsOneWidget);

    await tester.ensureVisible(find.text('Retry'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Could not search posts'), findsNothing);
    expect(find.text('Match page 2'), findsOneWidget);
  });
}
