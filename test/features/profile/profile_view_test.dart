import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/profile/profile_routes.dart';
import 'package:upfler_mobile/features/profile/screens/profile_view.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

import '../../support/fake_responder_adapter.dart';
import 'support/profile_test_support.dart';

const _postsPath = '/social/users/ada/posts';

List<Map<String, dynamic>> _posts(int from, int to) => [
  for (var i = from; i <= to; i++)
    postJson(id: 'post-$i', username: 'ada', content: 'Post body $i'),
];

void _tallSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
}

Finder _icon(FaIconData icon) => find.byWidgetPredicate(
  (w) => w is FaIcon && w.icon?.codePoint == icon.codePoint,
);

bool _isListRequest(RecordedRequest r) =>
    r.path == _postsPath && r.queryParameters['size'] == 10;

Map<String, dynamic> _trackerJson(String id, String title, String type) => {
  'id': id,
  'title': title,
  'current_value': 5,
  'target_value': 10,
  'unit_label': 'km',
  'unit_position': 'suffix',
  'step': 1,
  'color_theme': null,
  'publishing_type': type,
  'created_at': '2026-10-01T00:00:00Z',
};

Map<String, dynamic> _learningJson(String id, String title, String type) => {
  'id': id,
  'user_id': 'u1',
  'title': title,
  'takeaway': 'Takeaway of $title',
  'category': null,
  'publishing_type': type,
  'created_at': '2026-10-01T00:00:00Z',
  'updated_at': '2026-10-01T00:00:00Z',
  'rewards': null,
};

Future<void> _openTab(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).first);
  await tester.pumpAndSettle();
}

Future<void> _pumpOther(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  String username = 'ada',
  Brightness brightness = Brightness.light,
}) {
  return pumpProfileApp(
    tester,
    adapter: adapter,
    location: '/feed/users/$username',
    routes: [userProfileRoute()],
    brightness: brightness,
  );
}

Future<void> _pumpOwn(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  String location = '/you',
}) {
  return pumpProfileApp(
    tester,
    adapter: adapter,
    location: location,
    routes: [userProfileRoute()],
    username: 'demo',
    youBuilder: (state) =>
        YouProfileScreen(tab: profileTabFrom(state.uri.queryParameters['tab'])),
  );
}

FakeResponderAdapter _ownAdapter() {
  return FakeResponderAdapter((options) {
    switch (options.path) {
      case '/users/profile/demo':
        return (200, publicProfileJson(username: 'demo', mine: true));
      case '/social/users/demo/posts':
        return (200, pageJson([], total: 4));
      case '/habits/me':
        return (
          200,
          [
            habitProgressJson(
              templateId: 'h-private',
              name: 'Journal',
              publishingType: 'PRIVATE',
            ),
            habitProgressJson(templateId: 'h-public', name: 'Run'),
          ],
        );
      case '/goals/me':
        return (
          200,
          pageJson([
            {
              'id': 'g1',
              'title': 'Secret goal',
              'publishing_type': 'PRIVATE',
              'created_at': '2026-10-01T00:00:00Z',
            },
          ]),
        );
      case '/learnings':
        return (
          200,
          pageJson([_learningJson('l1', 'Hidden insight', 'PRIVATE')]),
        );
    }
    return (404, {'detail': 'not found'});
  });
}

void main() {
  testWidgets('header shows interests as one row of chips under the bio', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (
          200,
          publicProfileJson(
            username: 'ada',
            interests: [
              {'id': 'c1', 'name': 'Fitness', 'icon_url': 'x'},
              {'id': 'c2', 'name': 'Reading', 'icon_url': 'x'},
            ],
          ),
        );
      }
      if (options.path == _postsPath) return (200, pageJson([], total: 0));
      return (404, {'detail': 'not found'});
    });
    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('profile-interests')), findsOneWidget);
    expect(find.text('Fitness'), findsOneWidget);
    expect(find.text('Reading'), findsOneWidget);
    final header = tester.getRect(find.byKey(const ValueKey('profile-header')));
    final chip = tester.getTopLeft(find.byType(UiChip).first);
    expect(chip.dx - header.left, UiSpace.s4);
  });

  testWidgets('header has no interests row when there are none', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (200, publicProfileJson(username: 'ada'));
      }
      if (options.path == _postsPath) return (200, pageJson([], total: 0));
      return (404, {'detail': 'not found'});
    });
    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('profile-interests')), findsNothing);
  });

  testWidgets('own profile shows edit badge, Edit profile and settings', (
    tester,
  ) async {
    _tallSurface(tester);
    await _pumpOwn(tester, _ownAdapter());
    await tester.pumpAndSettle();

    expect(find.text('demo'), findsWidgets);
    expect(find.byKey(const ValueKey('avatar-edit-badge')), findsOneWidget);
    expect(find.text('Edit profile'), findsOneWidget);
    expect(find.text('Follow'), findsNothing);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Lvl 4 Scout'), findsOneWidget);
    expect(find.byKey(const ValueKey('profile-level-bar')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('profile-settings')));
    await tester.pumpAndSettle();
    expect(find.text('SETTINGS PAGE'), findsOneWidget);
  });

  testWidgets('header and tabs fit a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    await _pumpOwn(tester, _ownAdapter());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('following'), findsOneWidget);
  });

  testWidgets('Edit profile opens profile details', (tester) async {
    _tallSurface(tester);
    await _pumpOwn(tester, _ownAdapter());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE DETAILS PAGE'), findsOneWidget);
  });

  testWidgets('five tabs are present', (tester) async {
    _tallSurface(tester);
    await _pumpOwn(tester, _ownAdapter());
    await tester.pumpAndSettle();

    for (final label in ['Posts', 'Habits', 'Goals', 'Progress', 'Learnings']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('tab query selects the tab', (tester) async {
    _tallSurface(tester);
    await _pumpOwn(tester, _ownAdapter(), location: '/you?tab=learnings');
    await tester.pumpAndSettle();

    expect(find.text('Hidden insight'), findsOneWidget);
    expect(find.text('New learning'), findsOneWidget);
  });

  testWidgets('own learning card opens the learning inside the tab', (
    tester,
  ) async {
    _tallSurface(tester);
    await _pumpOwn(tester, _ownAdapter(), location: '/you?tab=learnings');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hidden insight'));
    await tester.pumpAndSettle();
    expect(find.text('LEARNING /you/learnings/l1'), findsOneWidget);
  });

  testWidgets('other profile opens on the tab from the query', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (
          200,
          publicProfileJson(
            goals: {
              'PUBLIC': [
                {'id': 'g1', 'title': 'Ship the engine'},
              ],
            },
          ),
        );
      }
      return (200, pageJson([], total: 0));
    });
    await pumpProfileApp(
      tester,
      adapter: adapter,
      location: '/feed/users/ada?tab=goals',
      routes: [userProfileRoute()],
    );
    await tester.pumpAndSettle();

    expect(find.text('Ship the engine'), findsOneWidget);
  });

  testWidgets('own private items show the visibility icon', (tester) async {
    _tallSurface(tester);
    final adapter = _ownAdapter();
    await _pumpOwn(tester, adapter);
    await tester.pumpAndSettle();

    await _openTab(tester, 'Habits');
    expect(adapter.countFor('/habits/me'), greaterThan(0));
    expect(find.text('Journal'), findsOneWidget);
    expect(find.text('Run'), findsOneWidget);
    expect(_icon(FontAwesomeIcons.lock), findsOneWidget);

    await _openTab(tester, 'Goals');
    expect(find.text('Secret goal'), findsOneWidget);
    expect(_icon(FontAwesomeIcons.lock), findsOneWidget);

    await _openTab(tester, 'Learnings');
    expect(find.text('Hidden insight'), findsOneWidget);
    expect(_icon(FontAwesomeIcons.lock), findsOneWidget);
  });

  testWidgets('other profile shows Follow and no owner controls', (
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
          ),
        );
      }
      if (options.path == _postsPath) {
        return (200, pageJson(_posts(1, 2), total: 2));
      }
      return (200, null);
    });

    await _pumpOther(tester, adapter);
    await tester.pump();
    expect(find.byType(UiSkeletonProfileHeader), findsOneWidget);

    gate.complete();
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsWidgets);
    expect(find.text('Follow'), findsOneWidget);
    expect(find.text('Edit profile'), findsNothing);
    expect(find.byKey(const ValueKey('avatar-edit-badge')), findsNothing);
    expect(find.byKey(const ValueKey('profile-settings')), findsNothing);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('Analytical engine enthusiast.'), findsOneWidget);
    expect(find.byTooltip('GitHub'), findsOneWidget);
    expect(find.text('Post body 1'), findsOneWidget);
  });

  testWidgets('other user tabs render only lists from the response', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (
          200,
          publicProfileJson(
            userProgress: {
              'PUBLIC': [habitProgressJson(name: 'Read daily')],
              'FRIENDS': [
                habitProgressJson(templateId: 'tpl-2', name: 'Stretch'),
              ],
            },
            goals: {
              'PUBLIC': [
                {'id': 'g1', 'title': 'Ship the engine'},
              ],
            },
            progressTrackers: {
              'PUBLIC': [_trackerJson('t1', 'Marathon prep', 'PUBLIC')],
              'PRIVATE': <Object?>[],
            },
            learnings: {
              'PUBLIC': [_learningJson('l1', 'Punch cards', 'PUBLIC')],
            },
          ),
        );
      }
      if (options.path == '/habits/me') {
        return (200, <Object>[]);
      }
      return (200, pageJson([], total: 0));
    });

    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    await _openTab(tester, 'Habits');
    expect(find.text('Read daily'), findsOneWidget);
    expect(find.text('Stretch'), findsOneWidget);
    expect(find.text('New habit'), findsNothing);

    await _openTab(tester, 'Goals');
    expect(find.text('Ship the engine'), findsOneWidget);
    expect(find.text('New goal'), findsNothing);

    await _openTab(tester, 'Progress');
    expect(find.text('Marathon prep'), findsOneWidget);
    expect(find.text('Best streak'), findsOneWidget);

    await _openTab(tester, 'Learnings');
    expect(find.text('Punch cards'), findsOneWidget);
    expect(_icon(FontAwesomeIcons.trash), findsNothing);

    for (final path in [
      '/goals/me',
      '/progress-trackers',
      '/learnings',
      '/habits/me/stats/overview',
    ]) {
      expect(adapter.countFor(path), 0, reason: path);
    }

    await tester.tap(find.text('Punch cards'));
    await tester.pumpAndSettle();
    expect(find.text('LEARNING /feed/learnings/l1'), findsOneWidget);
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

    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();

    expect(adapter.countFor('/users/me/following/ada'), 1);
    expect(adapter.requests.last.method, 'PUT');
    expect(find.text('Following'), findsOneWidget);
    expect(find.text('13'), findsOneWidget);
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

    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();

    expect(find.text('Follow is temporarily blocked'), findsOneWidget);
    expect(find.text('Follow'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('an unknown user shows the not found state', (tester) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter(
      (_) => (404, {'detail': 'User not found'}),
    );

    await _pumpOther(tester, adapter, username: 'ghost');
    await tester.pumpAndSettle();

    expect(find.text('This page wandered off'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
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

    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(
      find.byKey(const ValueKey('failure-view-couldNotLoad')),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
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
      if (options.path == _postsPath) {
        final page = options.queryParameters['page'] as int;
        return page == 1
            ? (200, pageJson(_posts(1, 10), total: 12))
            : (200, pageJson(_posts(11, 12), total: 12, page: 2));
      }
      return (200, null);
    });

    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();
    expect(adapter.requests.where(_isListRequest).length, 1);

    for (var i = 0; i < 6; i++) {
      await tester.drag(find.byType(ListView).first, const Offset(0, -2000));
      await tester.pumpAndSettle();
    }

    final lists = adapter.requests.where(_isListRequest).toList();
    expect(lists.length, 2);
    expect(lists.last.queryParameters['page'], 2);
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

    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    await _openTab(tester, 'Habits');
    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();

    expect(find.text('HABIT /feed/habits/tpl-1?user=ada'), findsOneWidget);
  });

  testWidgets('header follows the margin rhythm with equal action buttons', (
    tester,
  ) async {
    _tallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/users/profile/ada') {
        return (
          200,
          publicProfileJson(
            socialProfiles: [
              {'id': 's1', 'platform': 'github', 'url': 'https://g.com/a'},
            ],
          ),
        );
      }
      if (options.path == _postsPath) return (200, pageJson([], total: 0));
      return (404, {'detail': 'not found'});
    });
    await _pumpOther(tester, adapter);
    await tester.pumpAndSettle();

    final header = tester.getRect(find.byKey(const ValueKey('profile-header')));
    final follow = tester.getRect(find.byKey(const ValueKey('profile-follow')));
    final share = tester.getRect(find.byKey(const ValueKey('profile-share')));
    expect(follow.height, share.height);
    expect(follow.top, share.top);
    expect(follow.width, share.width);
    expect(follow.left - header.left, UiSpace.s4);
    expect(header.right - share.right, UiSpace.s4);

    final tabs = tester.getRect(find.byKey(const ValueKey('profile-tabs')));
    expect(tabs.left - header.left, UiSpace.s4);
    expect(header.right - tabs.right, UiSpace.s4);
    expect(tabs.top - follow.bottom, greaterThanOrEqualTo(UiSpace.s4));

    final bio = tester.getRect(find.byKey(const ValueKey('profile-bio')));
    final github = tester.getRect(find.byTooltip('GitHub'));
    expect(github.top, greaterThan(bio.bottom));
    expect(github.left - header.left, UiSpace.s4);
    expect(github.bottom, lessThan(follow.top));

    final name = tester.getRect(find.byKey(const ValueKey('profile-name')));
    final bar = tester.getRect(find.byKey(const ValueKey('profile-level-bar')));
    expect(bar.top, greaterThan(name.bottom));
    expect(bar.bottom, lessThan(bio.top));
  });

  testWidgets('share profile copies the profile link', (tester) async {
    _tallSurface(tester);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await _pumpOwn(tester, _ownAdapter());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('profile-share')));
    await tester.pump();

    expect(copied, 'https://upfler.com/u/demo');
    expect(find.text('Copied'), findsOneWidget);
    expect(find.text('Link copied'), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Share'), findsOneWidget);
  });

  for (final brightness in Brightness.values) {
    testWidgets('long name and bio fit 320pt in ${brightness.name} mode', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      final adapter = FakeResponderAdapter((options) {
        if (options.path == '/users/profile/ada') {
          return (
            200,
            publicProfileJson(
              name: 'Augusta Ada King Countess of Lovelace Byron the Analyst',
              bio: 'Mathematician and writer. ' * 8,
              followers: 1234567,
              interests: [
                for (var i = 0; i < 6; i++)
                  {'id': 'c$i', 'name': 'Interest number $i', 'icon_url': 'x'},
              ],
              socialProfiles: [
                {'id': 's1', 'platform': 'github', 'url': 'https://g.com/a'},
                {'id': 's2', 'platform': 'twitter', 'url': 'https://x.com/a'},
                {'id': 's3', 'platform': 'linkedin', 'url': 'https://l.com/a'},
                {'id': 's4', 'platform': 'website', 'url': 'https://a.dev'},
              ],
              xpStatus: {
                'xp': 9000,
                'level': 19,
                'required_xp': 10000,
                'level_name': 'Legendary Grandmaster of Habits',
                'tier': 'Diamond',
                'current_level_xp': 8000,
                'next_level_xp': 10000,
                'xp_into_level': 1000,
                'xp_for_next_level': 2000,
                'is_max_level': false,
              },
            ),
          );
        }
        if (options.path == _postsPath) return (200, pageJson([], total: 0));
        return (404, {'detail': 'not found'});
      });
      await _pumpOther(tester, adapter, brightness: brightness);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final follow = tester.getRect(
        find.byKey(const ValueKey('profile-follow')),
      );
      final share = tester.getRect(find.byKey(const ValueKey('profile-share')));
      expect(follow.center.dy, closeTo(share.center.dy, 0.5));
      expect(share.right, lessThanOrEqualTo(320 - UiSpace.s4));
      expect(
        tester.getRect(find.byKey(const ValueKey('profile-level-bar'))).width,
        greaterThan(UiSpace.s16),
      );
    });
  }
}
