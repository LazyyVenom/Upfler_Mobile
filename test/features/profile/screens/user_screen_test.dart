import 'package:flutter/material.dart';

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/profile/profile_routes.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/profile_test_support.dart';

import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

List<Map<String, dynamic>> _posts(int from, int to) => [
  for (var i = from; i <= to; i++)
    postJson(id: 'post-$i', username: 'ada', content: 'Post body $i'),
];

void _tallSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
}

void main() {
  testWidgets('shows loading, then the profile header and sections', (
    tester,
  ) async {
    _tallSurface(tester);
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == '/users/profile/ada') {
        await gate.future;
        return (
          200,
          publicProfileJson(
            socialProfiles: [
              {
                'id': 's1',
                'platform': 'github',
                'url': 'https://github.com/ada',
              },
            ],
            userProgress: {
              'PUBLIC': [habitProgressJson(name: 'Read daily')],
            },
            goals: {
              'PUBLIC': [
                {'id': 'g1', 'title': 'Ship the engine'},
              ],
            },
          ),
        );
      }
      if (options.path == '/social/users/ada/posts') {
        return (200, pageJson(_posts(1, 2), total: 2));
      }
      return (200, null);
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada',
      routes: [userProfileRoute()],
    );
    await tester.pump();
    expect(find.byType(UiSkeletonProfileHeader), findsOneWidget);

    gate.complete();
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsNWidgets(3));
    expect(find.textContaining('12 Followers'), findsOneWidget);
    expect(find.textContaining('3 Following'), findsOneWidget);
    expect(find.text('@ada · United Kingdom'), findsOneWidget);
    expect(find.text('Analytical engine enthusiast.'), findsOneWidget);
    expect(find.text('Ship the engine'), findsOneWidget);
    expect(find.text('Read daily'), findsOneWidget);
    expect(find.text('No custom habit templates.'), findsOneWidget);
    expect(find.byTooltip('GitHub'), findsOneWidget);
    expect(find.text('Post body 1'), findsOneWidget);
    expect(find.text('Follow'), findsOneWidget);
  });

  testWidgets('own profile shows edit and treasures instead of follow', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/demo') {
        return (200, publicProfileJson(username: 'demo', mine: true));
      }
      if (options.path == '/social/users/demo/posts') {
        return (200, pageJson([], total: 0));
      }
      return (200, null);
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/demo',
      routes: [userProfileRoute()],
      username: 'demo',
    );
    await tester.pumpAndSettle();

    expect(find.text('Follow'), findsNothing);
    expect(find.text('Treasures'), findsOneWidget);
    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE DETAILS PAGE'), findsOneWidget);
  });

  testWidgets('follow sends PUT and flips to following', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (200, publicProfileJson());
      }
      if (options.path == '/users/me/following/ada') {
        return (204, null);
      }
      return (200, pageJson([], total: 0));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();

    expect(adapter.countFor('/users/me/following/ada'), 1);
    expect(adapter.requests.last.method, 'PUT');
    expect(find.text('Following'), findsOneWidget);
    expect(find.textContaining('13 Followers'), findsOneWidget);
  });

  testWidgets('a failed follow rolls back and shows the error', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (200, publicProfileJson());
      }
      if (options.path == '/users/me/following/ada') {
        return (500, {'detail': 'Follow is temporarily blocked'});
      }
      return (200, pageJson([], total: 0));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();

    expect(find.text('Follow is temporarily blocked'), findsOneWidget);
    expect(find.text('Follow'), findsOneWidget);
    expect(find.textContaining('12 Followers'), findsOneWidget);
  });

  testWidgets('an unknown user shows the not found state', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter(
      (_) => (404, {'detail': 'User not found'}),
    );

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ghost',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    expect(find.text('User not found.'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('a server error offers retry', (tester) async {
    _tallSurface(tester);
    var calls = 0;
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        calls++;
        if (calls == 1) return (500, {'detail': 'boom'});
        return (200, publicProfileJson());
      }
      return (200, pageJson([], total: 0));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    expect(find.text('Could not load profile.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsOneWidget);
  });

  testWidgets('posts load the next page when scrolled to the end', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (200, publicProfileJson());
      }
      if (options.path == '/social/users/ada/posts') {
        final page = options.queryParameters['page'] as int;
        return page == 1
            ? (200, pageJson(_posts(1, 10), total: 12))
            : (200, pageJson(_posts(11, 12), total: 12, page: 2));
      }
      return (200, null);
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();
    expect(adapter.countFor('/social/users/ada/posts'), 1);

    for (var i = 0; i < 6; i++) {
      await tester.drag(find.byType(ListView).first, const Offset(0, -2000));
      await tester.pumpAndSettle();
    }

    expect(adapter.countFor('/social/users/ada/posts'), 2);
    expect(adapter.requests.last.queryParameters['page'], 2);
    expect(find.text('Post body 12'), findsOneWidget);
  });

  testWidgets('a habit opens its detail with the viewer for other users', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (
          200,
          publicProfileJson(
            userProgress: {
              'PUBLIC': [habitProgressJson(templateId: 'tpl-1', name: 'Read')],
            },
          ),
        );
      }
      return (200, pageJson([], total: 0));
    });

    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();

    expect(find.text('HABIT /feed/habits/tpl-1?user=ada'), findsOneWidget);
  });
}
