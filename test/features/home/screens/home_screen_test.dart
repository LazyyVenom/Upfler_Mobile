import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/home/screens/home_screen.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../auth/auth_fonts.dart';
import '../../social/support/social_test_support.dart';

const _composerHint = 'Share your progress, learnings, or milestone...';

Map<String, dynamic> _person(String username, String name) => {
  'username': username,
  'name': name,
  'avatar_url': null,
  'bio': null,
  'xp_points': 0,
};

FakeResponderAdapter _adapter({
  int feedTotal = 1,
  List<Object> feedItems = const [],
  Object? createdPost,
}) {
  return FakeResponderAdapter((options) {
    if (options.method == 'POST' && createdPost != null) {
      return (200, createdPost);
    }
    switch (options.path) {
      case '/social/feed':
        final page = options.queryParameters['page'] as int? ?? 1;
        if (page == 1) {
          return (200, pageJson(feedItems, total: feedTotal));
        }
        return (
          200,
          pageJson(
            [postJson(id: 'late', content: 'Page two post')],
            total: feedTotal,
            page: 2,
          ),
        );
      case '/habits/me':
        return (200, <Object>[]);
      case '/tasks/me':
        return (200, pageJson(<Object>[]));
      case '/goals/me':
        return (200, pageJson(<Object>[]));
      case '/users/suggested':
        return (200, pageJson([_person('grace', 'Grace Hopper')]));
      default:
        return (404, {'detail': 'Not found'});
    }
  });
}

Future<void> _pumpHome(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  Size size = const Size(800, 1600),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await pumpSocialApp(
    tester,
    adapter: adapter,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    ],
  );
  await tester.pumpAndSettle();
}

void main() {
  useAuthFonts();

  testWidgets('renders every section in phone order', (tester) async {
    final adapter = _adapter(
      feedItems: [postJson(id: 'a', content: 'First win')],
    );
    await _pumpHome(tester, adapter);

    final composer = tester.getTopLeft(find.text(_composerHint)).dy;
    final progress = tester.getTopLeft(find.text("Today's Progress")).dy;
    final tasks = tester.getTopLeft(find.text("Today's Tasks")).dy;
    final goals = tester.getTopLeft(find.text('Goals You Mentioned')).dy;
    final people = tester.getTopLeft(find.text('Cool People')).dy;
    final feed = tester.getTopLeft(find.text('First win')).dy;

    expect(composer, lessThan(progress));
    expect(progress, lessThan(tasks));
    expect(tasks, lessThan(goals));
    expect(goals, lessThan(people));
    expect(people, lessThan(feed));
    expect(find.text('No long-term goals set'), findsOneWidget);
    expect(find.text('Grace Hopper'), findsOneWidget);
    expect(adapter.countFor('/social/feed'), 1);
  });

  testWidgets('loads the next feed page when scrolled to the end', (
    tester,
  ) async {
    final adapter = _adapter(
      feedTotal: 25,
      feedItems: [
        for (var i = 0; i < 20; i++) postJson(id: 'p$i', content: 'Post $i'),
      ],
    );
    await _pumpHome(tester, adapter);
    expect(find.text('Page two post'), findsNothing);

    await tester.dragUntilVisible(
      find.text('Page two post'),
      find.byType(CustomScrollView),
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();

    expect(find.text('Page two post'), findsOneWidget);
    final pages = adapter.requests
        .where((r) => r.path == '/social/feed')
        .map((r) => r.queryParameters['page'])
        .toList();
    expect(pages, containsAllInOrder([1, 2]));
  });

  testWidgets('pull to refresh refetches the feed and the widgets', (
    tester,
  ) async {
    final adapter = _adapter(
      feedItems: [postJson(id: 'a', content: 'First win')],
    );
    await _pumpHome(tester, adapter);
    final feedBefore = adapter.countFor('/social/feed');
    final habitsBefore = adapter.countFor('/habits/me');
    final goalsBefore = adapter.countFor('/goals/me');
    final peopleBefore = adapter.countFor('/users/suggested');

    unawaited(
      tester.state<RefreshIndicatorState>(find.byType(RefreshIndicator)).show(),
    );
    await tester.pumpAndSettle();

    expect(adapter.countFor('/social/feed'), greaterThan(feedBefore));
    expect(adapter.countFor('/habits/me'), greaterThan(habitsBefore));
    expect(adapter.countFor('/goals/me'), greaterThan(goalsBefore));
    expect(adapter.countFor('/users/suggested'), greaterThan(peopleBefore));
  });

  testWidgets('tablet layout shows the right column beside the feed', (
    tester,
  ) async {
    final adapter = _adapter(
      feedItems: [postJson(id: 'a', content: 'First win')],
    );
    await _pumpHome(tester, adapter, size: const Size(1200, 900));

    final composer = tester.getTopLeft(find.text(_composerHint));
    final progress = tester.getTopLeft(find.text("Today's Progress"));
    final feed = tester.getTopLeft(find.text('First win'));

    expect(composer.dx, lessThan(progress.dx));
    expect(feed.dx, lessThan(progress.dx));
    expect((progress.dy - composer.dy).abs(), lessThan(40));
    expect(progress.dx, greaterThanOrEqualTo(1200 - 16 - 320));
  });

  testWidgets('a published post shows at the top of the All feed', (
    tester,
  ) async {
    final adapter = _adapter(
      feedItems: [postJson(id: 'a', content: 'First win')],
      createdPost: postJson(id: 'new', content: 'Fresh post'),
    );
    await _pumpHome(tester, adapter);

    await tester.tap(find.text(_composerHint));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), 'Fresh post');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Publish Post'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    final fresh = tester.getTopLeft(find.text('Fresh post')).dy;
    final first = tester.getTopLeft(find.text('First win')).dy;
    expect(fresh, lessThan(first));
  });
}
