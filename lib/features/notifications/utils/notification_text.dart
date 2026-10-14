import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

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
    NotificationType.follow when actor != null => '/u/${actor.username}',
    NotificationType.reaction when entityId != null => '/p/$entityId',
    _ => null,
  };
}

String relativeTime(DateTime createdAt, DateTime now, String timeZone) {
  final diffMinutes = now.difference(createdAt).inMinutes;
  if (diffMinutes < 1) {
    return 'now';
  }
  if (diffMinutes < 60) {
    return '${diffMinutes}m ago';
  }
  final diffHours = diffMinutes ~/ 60;
  if (diffHours < 24) {
    return '${diffHours}h ago';
  }
  final diffDays = diffHours ~/ 24;
  if (diffDays < 7) {
    return '${diffDays}d ago';
  }
  return DateFormat.yMd().format(inTimeZone(createdAt, timeZone));
}
