import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/notifications/models/notification_filter.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(<NotificationResponse>[]) List<NotificationResponse> items,
    @Default(0) int page,
    @Default(false) bool hasMore,
    @Default(NotificationFilter.all) NotificationFilter filter,
    @Default(false) bool loading,
    String? error,
  }) = _NotificationsState;
}
