import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_tab_count.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/notifications/screens/notifications_screen.dart';
import 'package:upfler_mobile/features/you/screens/notification_settings_screen.dart';
import 'package:upfler_mobile/shared/widgets/ui_switch.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/settle.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

Map<String, dynamic> _notif({
  required String id,
  String type = 'FOLLOW',
  String category = 'SOCIAL',
  String? entityId,
  bool read = false,
  String name = 'Ravi K',
  Map<String, dynamic>? payload,
}) => {
  'id': id,
  'type': type,
  'category': category,
  'entity_id': entityId,
  'payload': payload,
  'read': read,
  'created_at': '2026-10-14T09:00:00Z',
  'actor': {'username': 'ravi', 'name': name, 'avatar_url': null},
};

class _Server {
  _Server({required this.items, this.unread = 1, this.listStatus = 200});

  List<Map<String, dynamic>> items;
  int unread;
  int listStatus;
  bool failDelete = false;

  late final FakeResponderAdapter adapter = FakeResponderAdapter(_respond);

  List<RecordedRequest> get requests => adapter.requests;

  List<RecordedRequest> where(String method, String path) =>
      requests.where((r) => r.method == method && r.path == path).toList();

  (int, Object?) _respond(RequestOptions options) {
    final path = options.path;
    final method = options.method;
    if (method == 'GET' && path == '/notifications') {
      if (listStatus != 200) {
        return (listStatus, {'detail': 'Server down'});
      }
      return (
        200,
        {
          'items': items,
          'total': items.length,
          'page': 1,
          'size': 20,
          'pages': 1,
        },
      );
    }
    if (method == 'GET' && path == '/notifications/unread-count') {
      return (200, {'count': unread});
    }
    if (method == 'PATCH' && path.startsWith('/notifications/')) {
      final id = path.substring('/notifications/'.length);
      final read = (options.data as Map<String, dynamic>)['read'] as bool;
      items = [
        for (final n in items) n['id'] == id ? {...n, 'read': read} : n,
      ];
      unread = items.where((n) => n['read'] == false).length;
      return (204, null);
    }
    if (method == 'POST' && path == '/notifications/read-all') {
      unread = 0;
      items = [
        for (final n in items) {...n, 'read': true},
      ];
      return (204, null);
    }
    if (method == 'DELETE') {
      if (failDelete) return (500, {'detail': 'boom'});
      items = items.where((n) => '/notifications/${n['id']}' != path).toList();
      return (204, null);
    }
    if (method == 'PATCH' && path == '/users/me/notification-preferences') {
      return (200, {'social_alerts': false, 'streak_reminders': false});
    }
    if (method == 'GET' && path == '/users/me/notification-preferences') {
      return (200, {'social_alerts': true, 'streak_reminders': false});
    }
    return (204, null);
  }
}

final _now = DateTime.utc(2026, 10, 14, 12);

Future<void> _pumpScreen(WidgetTester tester, _Server server) async {
  final overrides = await tester.runAsync(
    () => testOverrides(adapter: server.adapter),
  );
  final router = GoRouter(
    initialLocation: '/notifications',
    routes: [
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/feed/notifications/settings',
        builder: (context, state) => const NotificationSettingsScreen(),
      ),
      GoRoute(
        path: '/feed/posts/:post_id',
        builder: (context, state) =>
            Scaffold(body: Text('post ${state.pathParameters['post_id']}')),
      ),
      GoRoute(
        path: '/feed/users/:username',
        builder: (context, state) =>
            Scaffold(body: Text('profile ${state.pathParameters['username']}')),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...?overrides,
        currentUsernameProvider.overrideWithValue('me'),
        clockProvider.overrideWithValue(() => _now),
      ],
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: router,
        builder: (context, child) => UiToastHost(child: child!),
      ),
    ),
  );
  await settleWidgets(tester);
}

void main() {
  testWidgets('renders notifications without inline preferences', (
    tester,
  ) async {
    final server = _Server(
      items: [
        _notif(id: 'a'),
        _notif(
          id: 'b',
          type: 'REACTION',
          entityId: 'post-1',
          read: true,
          name: 'Asha',
        ),
      ],
      unread: 1,
    );

    await _pumpScreen(tester, server);

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Ravi K followed you'), findsOneWidget);
    expect(find.text('Asha reacted to your post'), findsOneWidget);
    expect(find.text('Notification Preferences'), findsNothing);
    expect(server.where('GET', '/notifications').single.queryParameters, {
      'page': 1,
      'size': 20,
    });
  });

  testWidgets('mark all read sits in the header row beside the title', (
    tester,
  ) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1);

    await _pumpScreen(tester, server);

    final titleY = tester.getCenter(find.text('Notifications')).dy;
    final actionY = tester.getCenter(find.text('Mark all read')).dy;
    expect((titleY - actionY).abs(), lessThan(8));
  });

  testWidgets('shows the empty state when there are no notifications', (
    tester,
  ) async {
    final server = _Server(items: [], unread: 0);

    await _pumpScreen(tester, server);

    expect(find.text('No notifications yet'), findsOneWidget);
    expect(find.text('Mark all read'), findsNothing);
  });

  testWidgets('shows an error with retry and reloads on retry', (tester) async {
    final server = _Server(items: [], listStatus: 500);

    await _pumpScreen(tester, server);

    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(
      find.byKey(const ValueKey('failure-inline-couldNotLoad')),
      findsOneWidget,
    );
    expect(server.where('GET', '/notifications'), hasLength(1));

    server.listStatus = 200;
    server.items = [_notif(id: 'a')];
    await tester.tap(find.text('Retry'));
    await settleWidgets(tester);

    expect(server.where('GET', '/notifications'), hasLength(2));
    expect(find.text('Ravi K followed you'), findsOneWidget);
  });

  testWidgets('Unread tab shows the unread count only when there is one', (
    tester,
  ) async {
    final server = _Server(
      items: [
        _notif(id: 'a'),
        _notif(id: 'b'),
      ],
      unread: 2,
    );
    await _pumpScreen(tester, server);

    expect(
      find.descendant(of: find.byType(UiTabCount), matching: find.text('2')),
      findsOneWidget,
    );

    await tester.tap(find.text('Mark all read'));
    await settleWidgets(tester);
    expect(find.byType(UiTabCount), findsNothing);
  });

  testWidgets('filters by the selected tab', (tester) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1);
    await _pumpScreen(tester, server);

    await tester.tap(find.text('Unread'));
    await settleWidgets(tester);

    final last = server.where('GET', '/notifications').last;
    expect(last.queryParameters['unread_only'], true);
    expect(last.queryParameters.containsKey('category'), isFalse);
  });

  testWidgets('mark as read sends PATCH and clears the unread badge', (
    tester,
  ) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1);
    await _pumpScreen(tester, server);

    await tester.tap(find.bySemanticsLabel('Mark as read'));
    await settleWidgets(tester);

    final patch = server.where('PATCH', '/notifications/a').single;
    expect(patch.data, {'read': true});
    expect(find.text('Mark all read'), findsNothing);
  });

  testWidgets('mark all read posts to read-all', (tester) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1);
    await _pumpScreen(tester, server);

    await tester.tap(find.text('Mark all read'));
    await settleWidgets(tester);

    expect(server.where('POST', '/notifications/read-all'), hasLength(1));
    expect(find.text('Mark all read'), findsNothing);
  });

  testWidgets('delete removes the row', (tester) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1);
    await _pumpScreen(tester, server);

    await tester.tap(find.bySemanticsLabel('Delete notification'));
    await settleWidgets(tester);

    expect(server.where('DELETE', '/notifications/a'), hasLength(1));
    expect(find.text('No notifications yet'), findsOneWidget);
  });

  testWidgets('failed delete restores the row and shows a toast', (
    tester,
  ) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1)
      ..failDelete = true;
    await _pumpScreen(tester, server);

    await tester.tap(find.bySemanticsLabel('Delete notification'));
    await settleWidgets(tester);

    expect(find.text('Ravi K followed you'), findsOneWidget);
    expect(find.text('Could not delete notification'), findsOneWidget);
  });

  testWidgets('tapping a follow notification opens the actor profile', (
    tester,
  ) async {
    final server = _Server(items: [_notif(id: 'a')], unread: 1);
    await _pumpScreen(tester, server);

    await tester.tap(find.text('Ravi K followed you'));
    await settleWidgets(tester);

    expect(server.where('PATCH', '/notifications/a'), hasLength(1));
    expect(find.text('profile ravi'), findsOneWidget);
  });

  testWidgets('comment and mention rows show the snippet and open the post', (
    tester,
  ) async {
    final server = _Server(
      items: [
        _notif(
          id: 'c',
          type: 'COMMENT',
          entityId: 'post-1',
          payload: {
            'post_id': 'post-1',
            'comment_id': 'comment-1',
            'snippet': 'Love this',
          },
        ),
        _notif(
          id: 'm',
          type: 'MENTION',
          entityId: 'comment-2',
          payload: {
            'post_id': 'post-2',
            'comment_id': 'comment-2',
            'snippet': 'cc @me',
          },
        ),
      ],
      unread: 2,
    );
    await _pumpScreen(tester, server);

    expect(find.text('Ravi K commented: Love this'), findsOneWidget);
    expect(
      find.text('Ravi K mentioned you in a comment: cc @me'),
      findsOneWidget,
    );

    await tester.tap(find.text('Ravi K mentioned you in a comment: cc @me'));
    await settleWidgets(tester);

    expect(server.where('PATCH', '/notifications/m'), hasLength(1));
    expect(find.text('post post-2'), findsOneWidget);
  });

  testWidgets('tapping the actor avatar opens the actor profile', (
    tester,
  ) async {
    final server = _Server(
      items: [_notif(id: 'a', type: 'REACTION', entityId: 'post-1')],
      unread: 1,
    );
    await _pumpScreen(tester, server);

    await tester.tap(find.byType(UserAvatar));
    await settleWidgets(tester);

    expect(find.text('profile ravi'), findsOneWidget);
  });

  testWidgets('settings gear opens notification settings', (tester) async {
    final server = _Server(items: []);
    await _pumpScreen(tester, server);

    await tester.tap(find.bySemanticsLabel('Notification settings'));
    await settleWidgets(tester);

    expect(find.text('Social alerts'), findsOneWidget);
    await tester.tap(find.byType(UiSwitch));
    await settleWidgets(tester);

    final patch = server
        .where('PATCH', '/users/me/notification-preferences')
        .single;
    expect(patch.data, {'social_alerts': false});
  });
}
