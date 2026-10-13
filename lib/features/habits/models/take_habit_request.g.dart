// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take_habit_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TakeHabitRequest _$TakeHabitRequestFromJson(Map<String, dynamic> json) =>
    _TakeHabitRequest(
      templateId: json['template_id'] as String,
      targetValue: (json['target_value'] as num).toDouble(),
      targetType:
          $enumDecodeNullable(_$TargetTypeEnumMap, json['target_type']) ??
          TargetType.daily,
      publishingType:
          $enumDecodeNullable(
            _$PublishingTypeEnumMap,
            json['publishing_type'],
          ) ??
          PublishingType.public,
    );

Map<String, dynamic> _$TakeHabitRequestToJson(_TakeHabitRequest instance) =>
    <String, dynamic>{
      'template_id': instance.templateId,
      'target_value': instance.targetValue,
      'target_type': _$TargetTypeEnumMap[instance.targetType]!,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
    };

const _$TargetTypeEnumMap = {
  TargetType.daily: 'DAILY',
  TargetType.weekly: 'WEEKLY',
  TargetType.monthly: 'MONTHLY',
};

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};
