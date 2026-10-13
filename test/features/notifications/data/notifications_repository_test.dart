import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/notifications/data/notifications_repository.dart';
import 'package:upfler_mobile/features/notifications/models/notification_category.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';

import '../../../support/fake_stream_adapter.dart';

const _notificationId = '99999999-0000-4000-8000-000000000001';

void main() {
  group('NotificationsRepository', () {
    test('fetchNotifications sends category, unread filter and paging and parses the page', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({
          'items': [
            {
              'id': _notificationId,
              'type': 'REACTION',
              'category': 'SOCIAL',
              'entity_id': '6f1c2a3e-0000-4000-8000-000000000001',
              'payload': {'reaction_type': 'FIRE'},
              'read': false,
              'created_at': '2026-10-13T09:15:00Z',
              'actor': {
                'username': 'ravi',
                'name': 'Ravi K',
                'avatar_url': null,
              },
            },
            {
              'id': '99999999-0000-4000-8000-000000000002',
              'type': 'LEVEL_UP',
              'category': 'PROGRESS',
              'entity_id': null,
              'payload': null,
              'read': true,
              'created_at': '2026-10-12T09:15:00Z',
              'actor': null,
            },
          ],
          'total': 2,
          'page': 2,
          'size': 20,
          'pages': 2,
        }),
      );
      final repo = NotificationsRepository(fakeDio(adapter));

      final page = await repo.fetchNotifications(
        category: NotificationCategory.social,
        unreadOnly: true,
        page: 2,
        size: 20,
      );

      final req = adapter.requests.single;
      expect(req.options.method, 'GET');
      expect(req.options.uri.path, '/notifications');
      expect(req.options.uri.queryParameters, {
        'category': 'SOCIAL',
        'unread_only': 'true',
        'page': '2',
        'size': '20',
      });
      expect(page.page, 2);
      expect(page.pages, 2);
      expect(page.items[0].id, _notificationId);
      expect(page.items[0].type, NotificationType.reaction);
      expect(page.items[0].category, NotificationCategory.social);
      expect(page.items[0].entityId, '6f1c2a3e-0000-4000-8000-000000000001');
      expect(page.items[0].payload, {'reaction_type': 'FIRE'});
      expect(page.items[0].read, isFalse);
      expect(page.items[0].actor!.username, 'ravi');
      expect(page.items[1].type, NotificationType.levelUp);
      expect(page.items[1].category, NotificationCategory.progress);
      expect(page.items[1].payload, isNull);
      expect(page.items[1].actor, isNull);
    });

    test(
      'fetchNotifications omits category and unread_only when not set',
      () async {
        final adapter = FakeStreamAdapter(
          body: jsonEncode({
            'items': <Object>[],
            'total': 0,
            'page': 1,
            'size': 20,
            'pages': 0,
          }),
        );
        final repo = NotificationsRepository(fakeDio(adapter));

        await repo.fetchNotifications();

        expect(adapter.requests.single.options.uri.queryParameters, {
          'page': '1',
          'size': '20',
        });
      },
    );

    test('fetchUnreadCount reads the count field', () async {
      final adapter = FakeStreamAdapter(body: jsonEncode({'count': 7}));
      final repo = NotificationsRepository(fakeDio(adapter));

      final count = await repo.fetchUnreadCount();

      final req = adapter.requests.single;
      expect(req.options.method, 'GET');
      expect(req.options.uri.path, '/notifications/unread-count');
      expect(count, 7);
    });

    test('markAllRead sends POST to read-all', () async {
      final adapter = FakeStreamAdapter(statusCode: 204);
      final repo = NotificationsRepository(fakeDio(adapter));

      await repo.markAllRead();

      final req = adapter.requests.single;
      expect(req.options.method, 'POST');
      expect(req.options.uri.path, '/notifications/read-all');
    });

    test('setRead sends PATCH with the read flag', () async {
      final adapter = FakeStreamAdapter(statusCode: 204);
      final repo = NotificationsRepository(fakeDio(adapter));

      await repo.setRead(_notificationId, read: true);

      final req = adapter.requests.single;
      expect(req.options.method, 'PATCH');
      expect(req.options.uri.path, '/notifications/$_notificationId');
      expect(req.json, {'read': true});
    });

    test('deleteNotification sends DELETE for the notification', () async {
      final adapter = FakeStreamAdapter(statusCode: 204);
      final repo = NotificationsRepository(fakeDio(adapter));

      await repo.deleteNotification(_notificationId);

      final req = adapter.requests.single;
      expect(req.options.method, 'DELETE');
      expect(req.options.uri.path, '/notifications/$_notificationId');
    });

    test('getPreferences reads both toggles', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({'social_alerts': true, 'streak_reminders': false}),
      );
      final repo = NotificationsRepository(fakeDio(adapter));

      final prefs = await repo.getPreferences();

      final req = adapter.requests.single;
      expect(req.options.method, 'GET');
      expect(req.options.uri.path, '/users/me/notification-preferences');
      expect(prefs.socialAlerts, isTrue);
      expect(prefs.streakReminders, isFalse);
    });

    test('updatePreferences sends only the provided toggles', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({'social_alerts': false, 'streak_reminders': false}),
      );
      final repo = NotificationsRepository(fakeDio(adapter));

      final prefs = await repo.updatePreferences(socialAlerts: false);

      final req = adapter.requests.single;
      expect(req.options.method, 'PATCH');
      expect(req.options.uri.path, '/users/me/notification-preferences');
      expect(req.json, {'social_alerts': false});
      expect(prefs.socialAlerts, isFalse);
    });
  });
}
