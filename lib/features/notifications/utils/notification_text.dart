import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';

String notificationText(NotificationResponse item) {
  final name = item.actor?.name ?? 'Someone';
  return switch (item.type) {
    NotificationType.follow => '$name followed you',
    NotificationType.reaction => '$name reacted to your post',
    NotificationType.levelUp =>
      'You reached level ${item.payload?['level'] ?? ''}'.trim(),
    NotificationType.system => _systemTitle(item),
  };
}

String _systemTitle(NotificationResponse item) {
  final title = item.payload?['title'];
  return title is String ? title : 'Notification';
}

String? notificationLink(NotificationResponse item) {
  final actor = item.actor;
  final entityId = item.entityId;
  return switch (item.type) {
    NotificationType.follow when actor != null =>
      '/feed/users/${actor.username}',
    NotificationType.reaction when entityId != null => '/feed/posts/$entityId',
    _ => null,
  };
}
