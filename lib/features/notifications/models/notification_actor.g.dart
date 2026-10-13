// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_actor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationActor _$NotificationActorFromJson(Map<String, dynamic> json) =>
    _NotificationActor(
      username: json['username'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
    );

Map<String, dynamic> _$NotificationActorToJson(_NotificationActor instance) =>
    <String, dynamic>{
      'username': instance.username,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
    };
