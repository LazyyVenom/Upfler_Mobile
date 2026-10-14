import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/notifications/models/notification_actor.dart';
import 'package:upfler_mobile/features/notifications/models/notification_category.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';
import 'package:upfler_mobile/features/notifications/utils/notification_text.dart';

NotificationResponse _item({
  NotificationType type = NotificationType.follow,
  String? entityId,
  Map<String, dynamic>? payload,
  NotificationActor? actor,
  DateTime? createdAt,
}) {
  return NotificationResponse(
    id: '99999999-0000-4000-8000-000000000001',
    type: type,
    category: NotificationCategory.social,
    entityId: entityId,
    payload: payload,
    read: false,
    createdAt: createdAt ?? DateTime.utc(2026, 10, 14, 12),
    actor: actor,
  );
}

const _ravi = NotificationActor(username: 'ravi', name: 'Ravi K');

void main() {
  group('notificationText', () {
    test('describes follows and reactions with the actor name', () {
      expect(notificationText(_item(actor: _ravi)), 'Ravi K followed you');
      expect(
        notificationText(_item(type: NotificationType.reaction, actor: _ravi)),
        'Ravi K reacted to your post',
      );
    });

    test('falls back to Someone when the actor is missing', () {
      expect(notificationText(_item()), 'Someone followed you');
    });

    test('reports the level for level ups', () {
      expect(
        notificationText(
          _item(type: NotificationType.levelUp, payload: {'level': 5}),
        ),
        'You reached level 5',
      );
      expect(
        notificationText(_item(type: NotificationType.levelUp)),
        'You reached level',
      );
    });

    test('uses the payload title for system notifications', () {
      expect(
        notificationText(
          _item(
            type: NotificationType.system,
            payload: {'title': 'Maintenance tonight'},
          ),
        ),
        'Maintenance tonight',
      );
      expect(
        notificationText(_item(type: NotificationType.system)),
        'Notification',
      );
    });
  });

  group('notificationLink', () {
    test('follows link to the actor profile', () {
      expect(notificationLink(_item(actor: _ravi)), '/u/ravi');
      expect(notificationLink(_item()), isNull);
    });

    test('reaction links to the post', () {
      expect(
        notificationLink(
          _item(
            type: NotificationType.reaction,
            entityId: 'post-1',
            actor: _ravi,
          ),
        ),
        '/p/post-1',
      );
      expect(
        notificationLink(_item(type: NotificationType.reaction, actor: _ravi)),
        isNull,
      );
    });

    test('level ups and system notifications have no link', () {
      expect(notificationLink(_item(type: NotificationType.levelUp)), isNull);
      expect(notificationLink(_item(type: NotificationType.system)), isNull);
    });
  });

  group('relativeTime', () {
    final now = DateTime.utc(2026, 10, 14, 12);

    test('uses now, minutes, hours and days like the website', () {
      expect(
        relativeTime(now.subtract(const Duration(seconds: 30)), now, 'UTC'),
        'now',
      );
      expect(
        relativeTime(now.subtract(const Duration(minutes: 5)), now, 'UTC'),
        '5m ago',
      );
      expect(
        relativeTime(now.subtract(const Duration(hours: 3)), now, 'UTC'),
        '3h ago',
      );
      expect(
        relativeTime(now.subtract(const Duration(days: 2)), now, 'UTC'),
        '2d ago',
      );
    });

    test('shows the calendar date after a week', () {
      final created = now.subtract(const Duration(days: 10));
      expect(relativeTime(created, now, 'UTC'), isNot(endsWith('ago')));
      expect(relativeTime(created, now, 'UTC'), isNotEmpty);
    });
  });
}
