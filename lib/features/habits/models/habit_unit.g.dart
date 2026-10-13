// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_unit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitUnit _$HabitUnitFromJson(Map<String, dynamic> json) => _HabitUnit(
  id: json['id'] as String,
  name: json['name'] as String,
  abbreviation: json['abbreviation'] as String?,
  minValue: (json['min_value'] as num).toDouble(),
  maxValue: (json['max_value'] as num).toDouble(),
  stepSize: (json['step_size'] as num?)?.toDouble(),
);

Map<String, dynamic> _$HabitUnitToJson(_HabitUnit instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'abbreviation': instance.abbreviation,
      'min_value': instance.minValue,
      'max_value': instance.maxValue,
      'step_size': instance.stepSize,
    };
