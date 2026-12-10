import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';

String notificationText(NotificationResponse item) {
  final name = item.actor?.name ?? 'Someone';
  return switch (item.type) {
    NotificationType.follow => '$name followed you',
    NotificationType.reaction => '$name reacted to your post',
    NotificationType.comment => _withSnippet('$name commented', item),
    NotificationType.mention => _withSnippet(
      _payloadString(item, 'comment_id') == null
          ? '$name mentioned you in a post'
          : '$name mentioned you in a comment',
      item,
    ),
    NotificationType.levelUp =>
      'You reached level ${item.payload?['level'] ?? ''}'.trim(),
    NotificationType.system => _systemTitle(item),
  };
}

String _withSnippet(String lead, NotificationResponse item) {
  final snippet = _payloadString(
    item,
    'snippet',
  )?.replaceAll(RegExp(r'\s+'), ' ').trim();
  return snippet == null || snippet.isEmpty ? lead : '$lead: $snippet';
}

String? _payloadString(NotificationResponse item, String key) {
  final value = item.payload?[key];
  return value is String ? value : null;
}

String _systemTitle(NotificationResponse item) {
  final title = item.payload?['title'];
  return title is String ? title : 'Notification';
}

String? notificationLink(NotificationResponse item) {
  final actor = item.actor;
  final entityId = item.entityId;
  final postId = _payloadString(item, 'post_id');
  return switch (item.type) {
    NotificationType.follow when actor != null =>
      '/feed/users/${actor.username}',
    NotificationType.reaction when entityId != null => '/feed/posts/$entityId',
    NotificationType.comment ||
    NotificationType.mention when postId != null => '/feed/posts/$postId',
    _ => null,
  };
}
