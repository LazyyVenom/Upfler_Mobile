// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_habit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserHabit _$UserHabitFromJson(Map<String, dynamic> json) => _UserHabit(
  templateId: json['template_id'] as String,
  name: json['name'] as String,
  value: (json['value'] as num).toDouble(),
  streak: (json['streak'] as num).toInt(),
  targetValue: (json['target_value'] as num).toDouble(),
  unitName: json['unit_name'] as String?,
  unitAbbreviation: json['unit_abbreviation'] as String?,
  minValue: (json['min_value'] as num?)?.toDouble() ?? 0,
  targetType:
      $enumDecodeNullable(_$TargetTypeEnumMap, json['target_type']) ??
      TargetType.daily,
  publishingType: $enumDecodeNullable(
    _$PublishingTypeEnumMap,
    json['publishing_type'],
  ),
);

Map<String, dynamic> _$UserHabitToJson(_UserHabit instance) =>
    <String, dynamic>{
      'template_id': instance.templateId,
      'name': instance.name,
      'value': instance.value,
      'streak': instance.streak,
      'target_value': instance.targetValue,
      'unit_name': instance.unitName,
      'unit_abbreviation': instance.unitAbbreviation,
      'min_value': instance.minValue,
      'target_type': _$TargetTypeEnumMap[instance.targetType]!,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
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
