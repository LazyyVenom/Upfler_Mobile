import 'package:upfler_mobile/features/notifications/models/notification_category.dart';

enum NotificationFilter { all, unread, social, progress, system }

extension NotificationFilterQuery on NotificationFilter {
  NotificationCategory? get category => switch (this) {
    NotificationFilter.social => NotificationCategory.social,
    NotificationFilter.progress => NotificationCategory.progress,
    NotificationFilter.system => NotificationCategory.system,
    NotificationFilter.all || NotificationFilter.unread => null,
  };

  bool get unreadOnly => this == NotificationFilter.unread;
}
