import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum NotificationCategory { social, progress, system }

extension NotificationCategoryWire on NotificationCategory {
  String get wire => switch (this) {
    NotificationCategory.social => 'SOCIAL',
    NotificationCategory.progress => 'PROGRESS',
    NotificationCategory.system => 'SYSTEM',
  };
}
