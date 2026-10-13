// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_template_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitTemplateCreate _$HabitTemplateCreateFromJson(Map<String, dynamic> json) =>
    _HabitTemplateCreate(
      categoryId: json['category_id'] as String,
      name: json['name'] as String,
      iconId: json['icon_id'] as String?,
      habitType:
          $enumDecodeNullable(_$HabitTypeEnumMap, json['habit_type']) ??
          HabitType.positive,
      unitId: json['unit_id'] as String,
    );

Map<String, dynamic> _$HabitTemplateCreateToJson(
  _HabitTemplateCreate instance,
) => <String, dynamic>{
  'category_id': instance.categoryId,
  'name': instance.name,
  'icon_id': instance.iconId,
  'habit_type': _$HabitTypeEnumMap[instance.habitType]!,
  'unit_id': instance.unitId,
};

const _$HabitTypeEnumMap = {
  HabitType.positive: 'POSITIVE',
  HabitType.negative: 'NEGATIVE',
  HabitType.neutral: 'NEUTRAL',
};

_HabitTemplateCreated _$HabitTemplateCreatedFromJson(
  Map<String, dynamic> json,
) => _HabitTemplateCreated(
  id: json['id'] as String,
  categoryId: json['category_id'] as String,
  name: json['name'] as String,
  iconId: json['icon_id'] as String?,
  habitType: $enumDecode(_$HabitTypeEnumMap, json['habit_type']),
  isApproved: json['is_approved'] as bool,
  unitId: json['unit_id'] as String,
);

Map<String, dynamic> _$HabitTemplateCreatedToJson(
  _HabitTemplateCreated instance,
) => <String, dynamic>{
  'id': instance.id,
  'category_id': instance.categoryId,
  'name': instance.name,
  'icon_id': instance.iconId,
  'habit_type': _$HabitTypeEnumMap[instance.habitType]!,
  'is_approved': instance.isApproved,
  'unit_id': instance.unitId,
};
