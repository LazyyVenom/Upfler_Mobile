// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Task _$TaskFromJson(Map<String, dynamic> json) => _Task(
  id: json['id'] as String,
  title: json['title'] as String,
  completed: json['completed'] as bool? ?? false,
  publishingType:
      $enumDecodeNullable(_$PublishingTypeEnumMap, json['publishing_type']) ??
      PublishingType.private,
  endTime: json['end_time'] == null
      ? null
      : DateTime.parse(json['end_time'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
  rewards: json['rewards'] == null
      ? null
      : RewardSummary.fromJson(json['rewards'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TaskToJson(_Task instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'completed': instance.completed,
  'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
  'end_time': instance.endTime?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
  'completed_at': instance.completedAt?.toIso8601String(),
  'rewards': instance.rewards,
};

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};

_TaskCreate _$TaskCreateFromJson(Map<String, dynamic> json) => _TaskCreate(
  title: json['title'] as String,
  completed: json['completed'] as bool? ?? false,
  publishingType:
      $enumDecodeNullable(_$PublishingTypeEnumMap, json['publishing_type']) ??
      PublishingType.private,
  endTime: json['end_time'] == null
      ? null
      : DateTime.parse(json['end_time'] as String),
);

Map<String, dynamic> _$TaskCreateToJson(_TaskCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'completed': instance.completed,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
      'end_time': instance.endTime?.toIso8601String(),
    };

_TaskUpdate _$TaskUpdateFromJson(Map<String, dynamic> json) => _TaskUpdate(
  title: json['title'] as String?,
  completed: json['completed'] as bool?,
  publishingType: $enumDecodeNullable(
    _$PublishingTypeEnumMap,
    json['publishing_type'],
  ),
  endTime: json['end_time'] == null
      ? null
      : DateTime.parse(json['end_time'] as String),
);

Map<String, dynamic> _$TaskUpdateToJson(_TaskUpdate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'completed': instance.completed,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
      'end_time': instance.endTime?.toIso8601String(),
    };

_TaskStats _$TaskStatsFromJson(Map<String, dynamic> json) => _TaskStats(
  completedTotal: (json['completed_total'] as num).toInt(),
  openTotal: (json['open_total'] as num).toInt(),
);

Map<String, dynamic> _$TaskStatsToJson(_TaskStats instance) =>
    <String, dynamic>{
      'completed_total': instance.completedTotal,
      'open_total': instance.openTotal,
    };
