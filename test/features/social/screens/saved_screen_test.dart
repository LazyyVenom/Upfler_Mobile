import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/social/screens/saved_screen.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

final Map<String, dynamic> _postBookmark = {
  'id': 'bm-post',
  'target_type': 'POST',
  'target_id': 'post-1',
  'created_at': '2026-10-12T08:30:00Z',
  'title': 'Morning win',
  'content': null,
  'author': {'username': 'ada', 'name': 'Ada Lovelace', 'avatar_url': null},
  'category_name': null,
};

final Map<String, dynamic> _templateBookmark = {
  'id': 'bm-template',
  'target_type': 'HABIT_TEMPLATE',
  'target_id': 't1',
  'created_at': '2026-10-12T08:30:00Z',
  'title': null,
  'content': 'Read `daily`!',
  'author': null,
  'category_name': 'Fitness',
};

Future<void> _pump(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
}) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    location: '/saved',
    routes: [
      GoRoute(path: '/saved', builder: (context, state) => const SavedScreen()),
    ],
  );
}

void main() {
  testWidgets('lists saved posts and templates with their subtitles', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([_postBookmark, _templateBookmark])),
    );
    await _pump(tester, adapter: adapter);
    await tester.pumpAndSettle();

    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Morning win'), findsOneWidget);
    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('Read daily'), findsOneWidget);
    expect(find.text('Fitness'), findsOneWidget);
    expect(
      adapter.requests.single.queryParameters.containsKey('type'),
      isFalse,
    );
  });

  testWidgets('post author avatar and name open the author profile', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([_postBookmark])),
    );
    await _pump(tester, adapter: adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ada Lovelace'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada'), findsOneWidget);

    GoRouter.of(tester.element(find.text('PROFILE ada'))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(UserAvatar));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada'), findsOneWidget);
  });

  testWidgets('the posts tab requests only post bookmarks', (tester) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([_postBookmark])),
    );
    await _pump(tester, adapter: adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Posts'));
    await tester.pumpAndSettle();

    expect(adapter.requests.last.queryParameters['type'], 'POST');
  });

  testWidgets('empty list shows the empty state', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, pageJson(<Object>[])));
    await _pump(tester, adapter: adapter);
    await tester.pumpAndSettle();

    expect(find.text('Nothing saved yet'), findsOneWidget);
  });

  testWidgets('removing a bookmark deletes it and drops the row', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (options) => options.method == 'DELETE'
          ? (204, null)
          : (200, pageJson([_postBookmark])),
    );
    await _pump(tester, adapter: adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Remove bookmark'));
    await tester.pumpAndSettle();

    final delete = adapter.requests.firstWhere((r) => r.method == 'DELETE');
    expect(delete.path, '/bookmarks/POST/post-1');
    expect(find.text('Morning win'), findsNothing);
    expect(find.text('Nothing saved yet'), findsOneWidget);
  });
}
