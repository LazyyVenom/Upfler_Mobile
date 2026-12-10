import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/splash_screen.dart';
import 'package:upfler_mobile/core/session/session_user_cache.dart';
import 'package:upfler_mobile/features/feed/screens/feed_screen.dart';
import 'package:upfler_mobile/shared/layout/bottom_nav_item.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

import '../features/social/support/social_test_support.dart';
import '../support/fake_responder_adapter.dart';
import '../support/in_memory_token_storage.dart';
import '../support/settle.dart';
import '../support/test_app.dart';

const _me = {
  'email': 'demo@example.com',
  'username': demoUsername,
  'first_name': 'Demo',
  'xp_points': 0,
  'timezone': 'UTC',
};

const _homePaths = [
  '/social/feed',
  '/habits/me',
  '/notifications/unread-count',
];

Map<String, dynamic> _habit(String id) => {
  'template_id': id,
  'name': 'Read',
  'value': 0,
  'streak': 0,
  'target_value': 1,
  'unit_name': null,
  'unit_abbreviation': null,
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PRIVATE',
};

class _Backend {
  _Backend({this.meGate});

  final Completer<void>? meGate;

  late final adapter = FakeResponderAdapter(_respond);

  Future<(int, Object?)> _respond(RequestOptions options) async {
    await Future<void>.delayed(const Duration(milliseconds: 5));
    switch (options.path) {
      case '/users/me':
        await meGate?.future;
        return (200, _me);
      case '/social/feed':
        return (200, pageJson([postJson()]));
      case '/habits/me':
        return (200, [_habit('h1')]);
      case '/notifications/unread-count':
        return (200, {'count': 1});
      case '/tasks/me':
        return (200, pageJson(<Object>[]));
      case '/habits/templates':
        return (200, pageJson(<Object>[]));
      case '/tasks/me/stats':
        return (200, {'completed_total': 0, 'open_total': 0});
      case '/users/profile/demo':
        return (200, {'name': 'Demo', 'username': demoUsername, 'mine': true});
      case '/social/users/demo/posts':
        return (200, pageJson([postJson(id: 'mine', username: demoUsername)]));
      case '/avatars/me':
        return (
          200,
          {'loadout': <String, dynamic>{}, 'svg_data': '', 'version': 1},
        );
      default:
        return (404, {'detail': 'Not found'});
    }
  }

  int count(String path) => adapter.countFor(path);

  List<String> get paths => [for (final r in adapter.requests) r.path];
}

Future<void> _boot(
  WidgetTester tester,
  _Backend backend, {
  bool cachedUser = false,
  DateTime Function()? clock,
}) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  initTimeZones();
  final overrides = await testOverrides(
    adapter: backend.adapter,
    storage: InMemoryTokenStorage(access: 'a', refresh: 'r'),
  );
  if (cachedUser) {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(sessionUserKey, jsonEncode(_me));
  }
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        if (clock != null) clockProvider.overrideWithValue(clock),
      ],
      child: const UpflerApp(),
    ),
  );
}

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(BottomNavItem, label));
  await settleWidgets(tester);
}

void main() {
  testWidgets('home data loads in parallel with the user, once each', (
    tester,
  ) async {
    final meGate = Completer<void>();
    final backend = _Backend(meGate: meGate);
    await _boot(tester, backend);
    await settleWidgets(tester);

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(backend.count('/users/me'), 1);
    for (final path in _homePaths) {
      expect(backend.count(path), 1, reason: path);
    }

    meGate.complete();
    await settleWidgets(tester);

    expect(find.byType(FeedScreen), findsOneWidget);
    expect(backend.count('/users/me'), 1);
    for (final path in _homePaths) {
      expect(backend.count(path), 1, reason: path);
    }
    expect(backend.adapter.requests, hasLength(1 + _homePaths.length));
  });

  testWidgets('a cached user skips the splash wait for /users/me', (
    tester,
  ) async {
    final meGate = Completer<void>();
    final backend = _Backend(meGate: meGate);
    await _boot(tester, backend, cachedUser: true);
    await settleWidgets(tester);

    expect(meGate.isCompleted, isFalse);
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(FeedScreen), findsOneWidget);
    for (final path in _homePaths) {
      expect(backend.count(path), 1, reason: path);
    }

    meGate.complete();
    await settleWidgets(tester);
    expect(backend.count('/users/me'), 1);
    for (final path in _homePaths) {
      expect(backend.count(path), 1, reason: path);
    }
  });

  testWidgets('switching tabs and segments does not refetch loaded data', (
    tester,
  ) async {
    final backend = _Backend();
    await _boot(tester, backend, cachedUser: true);
    await settleWidgets(tester);

    await _tapTab(tester, 'Today');
    await tester.tap(find.text('Tasks').first);
    await settleWidgets(tester);
    expect(backend.count('/tasks/me'), 1);
    expect(backend.count('/tasks/me/stats'), 1);

    await tester.tap(find.text('Habits').first);
    await settleWidgets(tester);
    await tester.tap(find.text('Tasks').first);
    await settleWidgets(tester);
    await _tapTab(tester, 'Focus');
    await _tapTab(tester, 'You');
    await _tapTab(tester, 'Feed');
    await _tapTab(tester, 'Today');
    await _tapTab(tester, 'Focus');
    await _tapTab(tester, 'You');

    expect(backend.count('/tasks/me'), 1);
    expect(backend.count('/tasks/me/stats'), 1);
    expect(backend.count('/habits/me'), 1);
    expect(backend.count('/habits/templates'), 1);
    expect(backend.count('/social/feed'), 1);
    expect(backend.count('/notifications/unread-count'), 1);
    expect(backend.count('/users/me'), 1);
    expect(backend.count('/users/profile/demo'), 1);
    expect(backend.count('/social/users/demo/posts'), 1);
  });

  testWidgets('stale data refreshes on tab entry and on resume', (
    tester,
  ) async {
    var now = DateTime.utc(2026, 12, 10, 9);
    final backend = _Backend();
    await _boot(tester, backend, cachedUser: true, clock: () => now);
    await settleWidgets(tester);
    await _tapTab(tester, 'Today');
    await tester.tap(find.text('Tasks').first);
    await settleWidgets(tester);
    await _tapTab(tester, 'Feed');
    expect(backend.count('/tasks/me'), 1);
    expect(backend.count('/habits/me'), 1);

    now = now.add(const Duration(seconds: 30));
    await _tapTab(tester, 'Today');
    expect(backend.count('/tasks/me'), 1);
    expect(backend.count('/habits/me'), 1);

    now = now.add(const Duration(seconds: 61));
    await _tapTab(tester, 'Feed');
    expect(backend.count('/habits/me'), 2);
    expect(backend.count('/notifications/unread-count'), 2);
    expect(backend.count('/tasks/me'), 1);
    await _tapTab(tester, 'Today');
    expect(backend.count('/tasks/me'), 2);
    expect(backend.count('/tasks/me/stats'), 2);
    expect(backend.count('/habits/me'), 2);

    now = now.add(const Duration(minutes: 5));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settleWidgets(tester);
    expect(backend.count('/tasks/me'), 3);
    expect(backend.count('/tasks/me/stats'), 3);
    expect(backend.count('/habits/me'), 3);
    expect(backend.count('/notifications/unread-count'), 3);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settleWidgets(tester);
    expect(backend.count('/tasks/me'), 3);
    expect(backend.count('/habits/me'), 3);
  });
}
