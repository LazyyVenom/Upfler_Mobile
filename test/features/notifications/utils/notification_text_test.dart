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

    test('describes comments and mentions with the snippet', () {
      expect(
        notificationText(
          _item(
            type: NotificationType.comment,
            actor: _ravi,
            payload: {
              'post_id': 'post-1',
              'comment_id': 'c-1',
              'snippet': 'Great\n  streak',
            },
          ),
        ),
        'Ravi K commented: Great streak',
      );
      expect(
        notificationText(
          _item(
            type: NotificationType.mention,
            actor: _ravi,
            payload: {
              'post_id': 'post-1',
              'comment_id': 'c-1',
              'snippet': 'cc @me',
            },
          ),
        ),
        'Ravi K mentioned you in a comment: cc @me',
      );
      expect(
        notificationText(
          _item(
            type: NotificationType.mention,
            actor: _ravi,
            payload: {'post_id': 'post-1', 'comment_id': null, 'snippet': ''},
          ),
        ),
        'Ravi K mentioned you in a post',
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
      expect(notificationLink(_item(actor: _ravi)), '/feed/users/ravi');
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
        '/feed/posts/post-1',
      );
      expect(
        notificationLink(_item(type: NotificationType.reaction, actor: _ravi)),
        isNull,
      );
    });

    test('comments and mentions link to the payload post', () {
      for (final type in [NotificationType.comment, NotificationType.mention]) {
        expect(
          notificationLink(
            _item(
              type: type,
              entityId: 'c-1',
              actor: _ravi,
              payload: {'post_id': 'post-9', 'comment_id': 'c-1'},
            ),
          ),
          '/feed/posts/post-9',
        );
        expect(notificationLink(_item(type: type, actor: _ravi)), isNull);
      }
    });

    test('level ups and system notifications have no link', () {
      expect(notificationLink(_item(type: NotificationType.levelUp)), isNull);
      expect(notificationLink(_item(type: NotificationType.system)), isNull);
    });
  });
}
