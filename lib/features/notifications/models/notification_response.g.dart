// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationResponse _$NotificationResponseFromJson(
  Map<String, dynamic> json,
) => _NotificationResponse(
  id: json['id'] as String,
  type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
  category: $enumDecode(_$NotificationCategoryEnumMap, json['category']),
  entityId: json['entity_id'] as String?,
  payload: json['payload'] as Map<String, dynamic>?,
  read: json['read'] as bool,
  createdAt: DateTime.parse(json['created_at'] as String),
  actor: json['actor'] == null
      ? null
      : NotificationActor.fromJson(json['actor'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NotificationResponseToJson(
  _NotificationResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': _$NotificationTypeEnumMap[instance.type]!,
  'category': _$NotificationCategoryEnumMap[instance.category]!,
  'entity_id': instance.entityId,
  'payload': instance.payload,
  'read': instance.read,
  'created_at': instance.createdAt.toIso8601String(),
  'actor': instance.actor,
};

const _$NotificationTypeEnumMap = {
  NotificationType.follow: 'FOLLOW',
  NotificationType.reaction: 'REACTION',
  NotificationType.comment: 'COMMENT',
  NotificationType.mention: 'MENTION',
  NotificationType.levelUp: 'LEVEL_UP',
  NotificationType.system: 'SYSTEM',
};

const _$NotificationCategoryEnumMap = {
  NotificationCategory.social: 'SOCIAL',
  NotificationCategory.progress: 'PROGRESS',
  NotificationCategory.system: 'SYSTEM',
};
