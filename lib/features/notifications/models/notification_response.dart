import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/notifications/models/notification_actor.dart';
import 'package:upfler_mobile/features/notifications/models/notification_category.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';

part 'notification_response.freezed.dart';
part 'notification_response.g.dart';

@freezed
abstract class NotificationResponse with _$NotificationResponse {
  const factory NotificationResponse({
    required String id,
    required NotificationType type,
    required NotificationCategory category,
    @JsonKey(name: 'entity_id') String? entityId,
    Map<String, dynamic>? payload,
    required bool read,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    NotificationActor? actor,
  }) = _NotificationResponse;

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);
}
