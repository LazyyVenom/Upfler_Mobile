import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/profile/profile_routes.dart';
import 'package:upfler_mobile/features/profile/widgets/follow_list_row.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/profile_test_support.dart';

void _tallSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
}

void main() {
  testWidgets('lists followers with follow buttons and empty state', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/ada/followers') {
        return (
          200,
          pageJson([
            followItemJson(username: 'grace', followsYou: true),
            followItemJson(username: demoUsername, name: 'Demo'),
          ], total: 2),
        );
      }
      return (200, null);
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada/followers',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    expect(find.text('Grace Hopper'), findsOneWidget);
    expect(find.text('@grace'), findsOneWidget);
    expect(find.text('Follow Back'), findsOneWidget);
    expect(find.text('Demo'), findsOneWidget);
    expect(find.text('Follow'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(FollowListRow),
        matching: find.text('Following'),
      ),
      findsNothing,
    );
  });

  testWidgets('an empty list says so', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((_) => (200, pageJson([], total: 0)));

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada/following',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    expect(find.text('No users'), findsOneWidget);
    expect(adapter.requests.last.uri.path, '/users/ada/following');
  });

  testWidgets('a failed load shows the error with retry', (tester) async {
    _tallSurface(tester);
    var calls = 0;
    final adapter = FakeResponderAdapter((options) {
      if (options.path != '/users/ada/followers') return (200, null);
      calls++;
      if (calls == 1) return (500, {'detail': 'Lists are down'});
      return (200, pageJson([followItemJson(username: 'grace')], total: 1));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada/followers',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(
      find.byKey(const ValueKey('failure-inline-couldNotLoad')),
      findsOneWidget,
    );
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Grace Hopper'), findsOneWidget);
  });

  testWidgets('tapping a row opens that profile', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/grace') {
        return (
          200,
          publicProfileJson(
            username: 'grace',
            name: 'Grace Hopper',
            bio: 'Compilers',
          ),
        );
      }
      return (200, pageJson([followItemJson(username: 'grace')], total: 1));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada/followers',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Grace Hopper'));
    await tester.pumpAndSettle();

    expect(find.text('Compilers'), findsOneWidget);
    expect(adapter.countFor('/users/profile/grace'), 1);
  });

  testWidgets('the row follow button calls the endpoint and flips', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PUT') return (204, null);
      return (200, pageJson([followItemJson(username: 'grace')], total: 1));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada/followers',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();

    expect(adapter.countFor('/users/me/following/grace'), 1);
    expect(adapter.requests.last.method, 'PUT');
    expect(
      find.descendant(
        of: find.byType(FollowListRow),
        matching: find.text('Following'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('switching tabs opens the other list', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([followItemJson(username: 'grace')], total: 1)),
    );

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada/followers',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Following'));
    await tester.pumpAndSettle();

    expect(adapter.requests.last.uri.path, '/users/ada/following');
  });
}
