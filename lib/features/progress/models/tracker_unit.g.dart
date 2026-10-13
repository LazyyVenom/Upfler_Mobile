// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracker_unit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackerUnit _$TrackerUnitFromJson(Map<String, dynamic> json) => _TrackerUnit(
  id: json['id'] as String,
  label: json['label'] as String,
  value: json['value'] as String,
  position: $enumDecode(_$UnitPositionEnumMap, json['position']),
  category: json['category'] as String,
  isSystem: json['is_system'] as bool,
);

Map<String, dynamic> _$TrackerUnitToJson(_TrackerUnit instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'value': instance.value,
      'position': _$UnitPositionEnumMap[instance.position]!,
      'category': instance.category,
      'is_system': instance.isSystem,
    };

const _$UnitPositionEnumMap = {
  UnitPosition.prefix: 'prefix',
  UnitPosition.suffix: 'suffix',
};

_TrackerUnitCreate _$TrackerUnitCreateFromJson(Map<String, dynamic> json) =>
    _TrackerUnitCreate(
      label: json['label'] as String,
      value: json['value'] as String,
      position:
          $enumDecodeNullable(_$UnitPositionEnumMap, json['position']) ??
          UnitPosition.suffix,
      category: json['category'] as String? ?? 'custom',
    );

Map<String, dynamic> _$TrackerUnitCreateToJson(_TrackerUnitCreate instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
      'position': _$UnitPositionEnumMap[instance.position]!,
      'category': instance.category,
    };
