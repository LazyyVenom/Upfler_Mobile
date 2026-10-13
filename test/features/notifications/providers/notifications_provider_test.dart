import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/notifications/models/notification_filter.dart';
import 'package:upfler_mobile/features/notifications/providers/notification_preferences_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/notifications_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';

import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> _notif(String id, {bool read = false}) => {
  'id': id,
  'type': 'FOLLOW',
  'category': 'SOCIAL',
  'entity_id': null,
  'payload': null,
  'read': read,
  'created_at': '2026-10-13T09:15:00Z',
  'actor': {'username': 'ravi', 'name': 'Ravi K', 'avatar_url': null},
};

Map<String, dynamic> _page(
  List<Map<String, dynamic>> items,
  int page,
  int pages,
) => {
  'items': items,
  'total': items.length,
  'page': page,
  'size': 20,
  'pages': pages,
};

class _Backend {
  int unread = 3;
  bool failMutations = false;

  late final FakeResponderAdapter adapter = FakeResponderAdapter(_respond);

  (int, Object?) _respond(RequestOptions options) {
    final path = options.path;
    final method = options.method;
    if (method == 'GET' && path == '/notifications') {
      final page = options.queryParameters['page'] as int;
      if (page == 1) {
        return (200, _page([_notif('a'), _notif('b', read: true)], 1, 2));
      }
      return (200, _page([_notif('b', read: true), _notif('c')], 2, 2));
    }
    if (method == 'GET' && path == '/notifications/unread-count') {
      return (200, {'count': unread});
    }
    if (method == 'GET' && path == '/users/me/notification-preferences') {
      return (200, {'social_alerts': true, 'streak_reminders': false});
    }
    if (method == 'PATCH' && path == '/users/me/notification-preferences') {
      if (failMutations) return (500, {'detail': 'boom'});
      final body = options.data as Map<String, dynamic>;
      return (
        200,
        {
          'social_alerts': body['social_alerts'] ?? true,
          'streak_reminders': false,
        },
      );
    }
    if (failMutations) return (500, {'detail': 'boom'});
    return (204, null);
  }
}

ProviderContainer _container(_Backend backend) {
  final container = ProviderContainer(
    overrides: [
      dioProvider.overrideWithValue(buildFakeDio(backend.adapter)),
      currentUsernameProvider.overrideWithValue('me'),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Future<void> _settle(ProviderContainer container) async {
  await container.read(unreadCountProvider.future);
}

Future<void> _untilIdle(ProviderContainer container) async {
  await Future<void>.delayed(Duration.zero);
  while (container.read(notificationsProvider).loading) {
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }
}

void main() {
  test('reload fetches the first page and loadMore appends the next without duplicates', () async {
    final backend = _Backend();
    final container = _container(backend);
    await _settle(container);
    final notifier = container.read(notificationsProvider.notifier);

    await notifier.reload();

    final first = container.read(notificationsProvider);
    expect(first.items.map((n) => n.id), ['a', 'b']);
    expect(first.hasMore, isTrue);
    expect(first.page, 1);
    final firstReq = backend.adapter.requests
        .where((r) => r.path == '/notifications')
        .single;
    expect(firstReq.queryParameters, {'page': 1, 'size': 20});

    await notifier.loadMore();

    final second = container.read(notificationsProvider);
    expect(second.items.map((n) => n.id), ['a', 'b', 'c']);
    expect(second.hasMore, isFalse);
    expect(second.page, 2);
  });

  test(
    'setFilter sends unread_only for Unread and category for Social',
    () async {
      final backend = _Backend();
      final container = _container(backend);
      await _settle(container);
      final notifier = container.read(notificationsProvider.notifier);

      notifier.setFilter(NotificationFilter.unread);
      await _untilIdle(container);

      final unreadReq = backend.adapter.requests
          .where((r) => r.path == '/notifications')
          .last;
      expect(unreadReq.queryParameters['unread_only'], true);
      expect(unreadReq.queryParameters.containsKey('category'), isFalse);
      expect(
        container.read(notificationsProvider).filter,
        NotificationFilter.unread,
      );

      notifier.setFilter(NotificationFilter.social);
      await _untilIdle(container);

      final socialReq = backend.adapter.requests
          .where((r) => r.path == '/notifications')
          .last;
      expect(socialReq.queryParameters['category'], 'SOCIAL');
      expect(socialReq.queryParameters.containsKey('unread_only'), isFalse);
    },
  );

  test(
    'markRead updates the item and sends a PATCH with the read flag',
    () async {
      final backend = _Backend();
      final container = _container(backend);
      await _settle(container);
      final notifier = container.read(notificationsProvider.notifier);
      await notifier.reload();
      backend.unread = 2;

      final ok = await notifier.markRead('a', read: true);

      expect(ok, isTrue);
      final patch = backend.adapter.requests.singleWhere(
        (r) => r.method == 'PATCH',
      );
      expect(patch.path, '/notifications/a');
      expect(patch.data, {'read': true});
      expect(container.read(notificationsProvider).items.first.read, isTrue);
      expect(container.read(unreadCountProvider).value, 2);
    },
  );

  test('markRead rolls back when the request fails', () async {
    final backend = _Backend();
    final container = _container(backend);
    await _settle(container);
    final notifier = container.read(notificationsProvider.notifier);
    await notifier.reload();
    backend.failMutations = true;

    final ok = await notifier.markRead('a', read: true);

    expect(ok, isFalse);
    expect(container.read(notificationsProvider).items.first.read, isFalse);
  });

  test('markAllRead clears every unread item and the badge count', () async {
    final backend = _Backend();
    final container = _container(backend);
    await _settle(container);
    final notifier = container.read(notificationsProvider.notifier);
    await notifier.reload();
    backend.unread = 0;

    await notifier.markAllRead();

    expect(
      backend.adapter.requests.any(
        (r) => r.method == 'POST' && r.path == '/notifications/read-all',
      ),
      isTrue,
    );
    expect(
      container.read(notificationsProvider).items.every((n) => n.read),
      isTrue,
    );
    expect(container.read(unreadCountProvider).value, 0);
  });

  test(
    'remove drops the item and restores it at its position on failure',
    () async {
      final backend = _Backend();
      final container = _container(backend);
      await _settle(container);
      final notifier = container.read(notificationsProvider.notifier);
      await notifier.reload();

      expect(await notifier.remove('a'), isTrue);
      expect(container.read(notificationsProvider).items.map((n) => n.id), [
        'b',
      ]);

      backend.failMutations = true;
      expect(await notifier.remove('b'), isFalse);
      expect(container.read(notificationsProvider).items.map((n) => n.id), [
        'b',
      ]);
    },
  );

  test('setSocialAlerts saves the toggle and rolls back on failure', () async {
    final backend = _Backend();
    final container = _container(backend);
    final prefs = container.read(notificationPreferencesProvider.notifier);
    await container.read(notificationPreferencesProvider.future);

    await prefs.setSocialAlerts(false);

    final patch = backend.adapter.requests.singleWhere(
      (r) => r.method == 'PATCH',
    );
    expect(patch.data, {'social_alerts': false});
    expect(
      container.read(notificationPreferencesProvider).value!.socialAlerts,
      isFalse,
    );

    backend.failMutations = true;
    await prefs.setSocialAlerts(true);
    expect(
      container.read(notificationPreferencesProvider).value!.socialAlerts,
      isFalse,
    );
  });
}
