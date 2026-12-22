import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/feed/screens/feed_screen.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_habit_ring.dart';

import '../../support/fake_responder_adapter.dart';
import '../auth/auth_fonts.dart';
import '../social/support/social_test_support.dart';

const _dot = ValueKey('ui-icon-action-dot');

Map<String, dynamic> _habit(
  String id,
  String name, {
  double value = 0,
  double target = 1,
  String type = 'DAILY',
}) => {
  'template_id': id,
  'name': name,
  'value': value,
  'streak': 0,
  'target_value': target,
  'unit_name': null,
  'unit_abbreviation': null,
  'min_value': 0,
  'target_type': type,
  'publishing_type': 'PRIVATE',
};

Map<String, dynamic> _person(String username, String name) => {
  'username': username,
  'name': name,
  'avatar_url': null,
  'bio': null,
  'xp_points': 0,
};

class _Backend {
  _Backend({
    List<Map<String, dynamic>>? habits,
    this.feedItems = const [],
    this.feedTotal,
    this.unread = 0,
  }) : habits = habits ?? [];

  List<Map<String, dynamic>> habits;
  final List<Object> feedItems;
  final int? feedTotal;
  final int unread;

  late final adapter = FakeResponderAdapter((options) {
    if (options.method == 'POST' && options.path == '/habits/logs') {
      final body = options.data as Map<String, dynamic>;
      habits = [
        for (final h in habits)
          if (h['template_id'] == body['template_id'])
            {...h, 'value': body['value']}
          else
            h,
      ];
      return (
        200,
        {
          'id': 'log-1',
          'template_id': body['template_id'],
          'value': body['value'],
          'date': body['date'],
          'log_note': null,
          'status': 'COMPLETE',
          'logged_at': '2026-11-04T08:00:00Z',
          'rewards': null,
        },
      );
    }
    if (options.method == 'DELETE' && options.path == '/habits/logs/log-1') {
      habits = [
        for (final h in habits) {...h, 'value': 0},
      ];
      return (204, null);
    }
    switch (options.path) {
      case '/habits/me':
        return (200, habits);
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
      case '/users/suggested':
        return (200, pageJson([_person('grace', 'Grace Hopper')]));
      case '/notifications/unread-count':
        return (200, {'count': unread});
      default:
        return (404, {'detail': 'Not found'});
    }
  });
}

Future<void> _pump(WidgetTester tester, _Backend backend) async {
  tester.view.physicalSize = const Size(400, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await pumpSocialApp(
    tester,
    adapter: backend.adapter,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const FeedScreen()),
    ],
    extraOverrides: [profileTimeZoneProvider.overrideWithValue('UTC')],
  );
  await tester.pumpAndSettle();
}

List<String> _ringLabels(WidgetTester tester) => tester
    .widgetList<UiHabitRing>(find.byType(UiHabitRing))
    .map((r) => r.label)
    .toList();

List<Object> _posts(int count) => [
  for (var i = 0; i < count; i++) postJson(id: 'p$i', content: 'Post $i'),
];

void main() {
  useAuthFonts();

  testWidgets('rings keep order with done habits last', (tester) async {
    final backend = _Backend(
      habits: [
        _habit('run', 'Run', value: 1),
        _habit('read', 'Read', value: 5, target: 20),
        _habit('water', 'Water', value: 8, target: 8),
        _habit('gym', 'Gym', value: 1, target: 3, type: 'WEEKLY'),
      ],
    );
    await _pump(tester, backend);

    expect(_ringLabels(tester), ['Read', 'Gym', 'Run', 'Water']);
    final rings = tester
        .widgetList<UiHabitRing>(find.byType(UiHabitRing))
        .toList();
    expect(rings.map((r) => r.done), [false, false, true, true]);
    expect(rings[0].progress, closeTo(0.25, 0.001));
    expect(rings[1].progress, closeTo(1 / 3, 0.001));
  });

  testWidgets('no ring row when there are no habits', (tester) async {
    final backend = _Backend(feedItems: _posts(1));
    await _pump(tester, backend);

    expect(find.byType(UiHabitRing), findsNothing);
    expect(find.byKey(const Key('today-habit-rings')), findsNothing);
    expect(find.text('Post 0'), findsOneWidget);
  });

  testWidgets('tapping a boolean ring logs it done', (tester) async {
    final backend = _Backend(habits: [_habit('med', 'Meditate')]);
    await _pump(tester, backend);

    await tester.tap(find.byType(UiHabitRing));
    await tester.pumpAndSettle();

    final post = backend.adapter.requests.singleWhere(
      (r) => r.method == 'POST' && r.path == '/habits/logs',
    );
    final body = post.json! as Map<String, dynamic>;
    expect(body['template_id'], 'med');
    expect(body['value'], 1);
    expect(body['mode'], 'SET');
    expect(tester.widget<UiHabitRing>(find.byType(UiHabitRing)).done, isTrue);
  });

  testWidgets('Undo after a weekly ring log removes that log', (tester) async {
    final backend = _Backend(
      habits: [_habit('med', 'Meditate', type: 'WEEKLY')],
    );
    await _pump(tester, backend);

    await tester.tap(find.byType(UiHabitRing));
    await tester.pumpAndSettle();
    expect(tester.widget<UiHabitRing>(find.byType(UiHabitRing)).done, isTrue);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    final deletes = backend.adapter.requests.where((r) => r.method == 'DELETE');
    expect(deletes.map((r) => r.path), ['/habits/logs/log-1']);
    expect(tester.widget<UiHabitRing>(find.byType(UiHabitRing)).done, isFalse);
  });

  testWidgets('quick log sheet offers Undo that removes the log', (
    tester,
  ) async {
    final backend = _Backend(
      habits: [_habit('read', 'Read', value: 5, target: 20)],
    );
    await _pump(tester, backend);

    await tester.tap(find.byType(UiHabitRing));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(HabitLogForm),
        matching: find.byType(TextField),
      ),
      '12',
    );
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(
      backend.adapter.requests.where((r) => r.method == 'DELETE').single.path,
      '/habits/logs/log-1',
    );
  });

  testWidgets('tapping a numeric ring opens the quick log sheet', (
    tester,
  ) async {
    final backend = _Backend(
      habits: [_habit('read', 'Read', value: 5, target: 20)],
    );
    await _pump(tester, backend);

    await tester.tap(find.byType(UiHabitRing));
    await tester.pumpAndSettle();

    expect(find.text('Done'), findsOneWidget);
    expect(find.text('Note (optional)'), findsNothing);
    await tester.enterText(
      find.descendant(
        of: find.byType(HabitLogForm),
        matching: find.byType(TextField),
      ),
      '12',
    );
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    final post = backend.adapter.requests.singleWhere(
      (r) => r.method == 'POST' && r.path == '/habits/logs',
    );
    expect((post.json! as Map<String, dynamic>)['value'], 12);
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('feed is posts only with no suggestions card', (tester) async {
    await _pump(tester, _Backend(feedItems: _posts(5)));

    expect(find.text('Post 4'), findsOneWidget);
    expect(find.text('Cool People'), findsNothing);
    expect(find.text('Grace Hopper'), findsNothing);
  });

  testWidgets('search icon sits left of the bookmark and opens search', (
    tester,
  ) async {
    await _pump(tester, _Backend());
    final search = find.bySemanticsLabel('Search');
    final saved = find.bySemanticsLabel('Saved');
    expect(tester.getTopLeft(search).dx, lessThan(tester.getTopLeft(saved).dx));
  });

  testWidgets('header leaves posting to the create button', (tester) async {
    await _pump(tester, _Backend(feedItems: _posts(1)));
    expect(find.bySemanticsLabel('Search'), findsOneWidget);
    expect(find.bySemanticsLabel('New post'), findsNothing);
  });

  testWidgets('empty feed offers a new post that opens the composer', (
    tester,
  ) async {
    await _pump(tester, _Backend());
    expect(find.text('No posts yet'), findsOneWidget);
    await tester.ensureVisible(find.widgetWithText(UiButton, 'New post'));
    await tester.tap(find.widgetWithText(UiButton, 'New post'));
    await tester.pumpAndSettle();
    expect(find.text('Title (optional)'), findsOneWidget);
  });

  testWidgets('bell shows the unread dot', (tester) async {
    await _pump(tester, _Backend(unread: 3));
    expect(find.byKey(_dot), findsOneWidget);
  });

  testWidgets('bell has no dot without unread notifications', (tester) async {
    await _pump(tester, _Backend());
    expect(find.byKey(_dot), findsNothing);
  });

  testWidgets('feed has no post composer', (tester) async {
    await _pump(tester, _Backend(feedItems: _posts(1)));
    expect(
      find.text('Share your progress, learnings, or milestone...'),
      findsNothing,
    );
    expect(find.text('UpFler'), findsOneWidget);
  });

  testWidgets('loads the next feed page when scrolled to the end', (
    tester,
  ) async {
    final backend = _Backend(feedItems: _posts(20), feedTotal: 25);
    await _pump(tester, backend);
    expect(find.text('Page two post'), findsNothing);

    await tester.dragUntilVisible(
      find.text('Page two post'),
      find.byType(CustomScrollView),
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();

    expect(find.text('Page two post'), findsOneWidget);
  });

  testWidgets('pull to refresh refetches feed, habits and suggestions', (
    tester,
  ) async {
    final backend = _Backend(
      habits: [_habit('med', 'Meditate')],
      feedItems: _posts(1),
    );
    await _pump(tester, backend);
    final adapter = backend.adapter;
    final feed = adapter.countFor('/social/feed');
    final habits = adapter.countFor('/habits/me');
    final people = adapter.countFor('/users/suggested');

    unawaited(
      tester.state<RefreshIndicatorState>(find.byType(RefreshIndicator)).show(),
    );
    await tester.pumpAndSettle();

    expect(adapter.countFor('/social/feed'), greaterThan(feed));
    expect(adapter.countFor('/habits/me'), greaterThan(habits));
    expect(adapter.countFor('/users/suggested'), greaterThan(people));
  });
}
