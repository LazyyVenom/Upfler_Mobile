// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitTemplate _$HabitTemplateFromJson(Map<String, dynamic> json) =>
    _HabitTemplate(
      id: json['id'] as String,
      categoryName: json['category_name'] as String,
      name: json['name'] as String,
      iconUrl: json['icon_url'] as String?,
      habitType: $enumDecode(_$HabitTypeEnumMap, json['habit_type']),
      unitName: json['unit_name'] as String,
      unitAbbreviation: json['unit_abbreviation'] as String?,
    );

Map<String, dynamic> _$HabitTemplateToJson(_HabitTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_name': instance.categoryName,
      'name': instance.name,
      'icon_url': instance.iconUrl,
      'habit_type': _$HabitTypeEnumMap[instance.habitType]!,
      'unit_name': instance.unitName,
      'unit_abbreviation': instance.unitAbbreviation,
    };

const _$HabitTypeEnumMap = {
  HabitType.positive: 'POSITIVE',
  HabitType.negative: 'NEGATIVE',
  HabitType.neutral: 'NEUTRAL',
};
