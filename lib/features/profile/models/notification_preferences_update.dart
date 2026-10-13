import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_preferences_update.freezed.dart';
part 'notification_preferences_update.g.dart';

@freezed
abstract class NotificationPreferencesUpdate
    with _$NotificationPreferencesUpdate {
  const factory NotificationPreferencesUpdate({
    @JsonKey(name: 'social_alerts', includeIfNull: false) bool? socialAlerts,
    @JsonKey(name: 'streak_reminders', includeIfNull: false)
    bool? streakReminders,
  }) = _NotificationPreferencesUpdate;

  factory NotificationPreferencesUpdate.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesUpdateFromJson(json);
}
