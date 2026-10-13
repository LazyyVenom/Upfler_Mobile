// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_preferences_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationPreferencesUpdate _$NotificationPreferencesUpdateFromJson(
  Map<String, dynamic> json,
) => _NotificationPreferencesUpdate(
  socialAlerts: json['social_alerts'] as bool?,
  streakReminders: json['streak_reminders'] as bool?,
);

Map<String, dynamic> _$NotificationPreferencesUpdateToJson(
  _NotificationPreferencesUpdate instance,
) => <String, dynamic>{
  'social_alerts': ?instance.socialAlerts,
  'streak_reminders': ?instance.streakReminders,
};
