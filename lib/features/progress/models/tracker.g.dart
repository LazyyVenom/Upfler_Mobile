// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Tracker _$TrackerFromJson(Map<String, dynamic> json) => _Tracker(
  id: json['id'] as String,
  title: json['title'] as String,
  currentValue: (json['current_value'] as num).toDouble(),
  targetValue: (json['target_value'] as num).toDouble(),
  unitLabel: json['unit_label'] as String?,
  unitPosition: $enumDecode(_$UnitPositionEnumMap, json['unit_position']),
  step: (json['step'] as num).toDouble(),
  colorTheme: json['color_theme'] as String?,
  publishingType: $enumDecodeNullable(
    _$PublishingTypeEnumMap,
    json['publishing_type'],
  ),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$TrackerToJson(_Tracker instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'current_value': instance.currentValue,
  'target_value': instance.targetValue,
  'unit_label': instance.unitLabel,
  'unit_position': _$UnitPositionEnumMap[instance.unitPosition]!,
  'step': instance.step,
  'color_theme': instance.colorTheme,
  'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
  'created_at': instance.createdAt.toIso8601String(),
};

const _$UnitPositionEnumMap = {
  UnitPosition.prefix: 'prefix',
  UnitPosition.suffix: 'suffix',
};

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};

_TrackerCreate _$TrackerCreateFromJson(Map<String, dynamic> json) =>
    _TrackerCreate(
      title: json['title'] as String,
      targetValue: (json['target_value'] as num).toDouble(),
      unitLabel: json['unit_label'] as String?,
      unitPosition:
          $enumDecodeNullable(_$UnitPositionEnumMap, json['unit_position']) ??
          UnitPosition.suffix,
      step: (json['step'] as num?)?.toDouble() ?? 1,
      colorTheme: json['color_theme'] as String?,
      publishingType: $enumDecodeNullable(
        _$PublishingTypeEnumMap,
        json['publishing_type'],
      ),
    );

Map<String, dynamic> _$TrackerCreateToJson(_TrackerCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'target_value': instance.targetValue,
      'unit_label': instance.unitLabel,
      'unit_position': _$UnitPositionEnumMap[instance.unitPosition]!,
      'step': instance.step,
      'color_theme': instance.colorTheme,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
    };

_TrackerUpdate _$TrackerUpdateFromJson(Map<String, dynamic> json) =>
    _TrackerUpdate(
      title: json['title'] as String?,
      targetValue: (json['target_value'] as num?)?.toDouble(),
      unitLabel: json['unit_label'] as String?,
      unitPosition: $enumDecodeNullable(
        _$UnitPositionEnumMap,
        json['unit_position'],
      ),
      step: (json['step'] as num?)?.toDouble(),
      colorTheme: json['color_theme'] as String?,
      publishingType: $enumDecodeNullable(
        _$PublishingTypeEnumMap,
        json['publishing_type'],
      ),
    );

Map<String, dynamic> _$TrackerUpdateToJson(_TrackerUpdate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'target_value': instance.targetValue,
      'unit_label': instance.unitLabel,
      'unit_position': _$UnitPositionEnumMap[instance.unitPosition],
      'step': instance.step,
      'color_theme': instance.colorTheme,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
    };

_TrackerEntry _$TrackerEntryFromJson(Map<String, dynamic> json) =>
    _TrackerEntry(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$TrackerEntryToJson(_TrackerEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'note': instance.note,
      'created_at': instance.createdAt.toIso8601String(),
    };

_TrackerEntryCreate _$TrackerEntryCreateFromJson(Map<String, dynamic> json) =>
    _TrackerEntryCreate(
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$TrackerEntryCreateToJson(_TrackerEntryCreate instance) =>
    <String, dynamic>{'amount': instance.amount, 'note': instance.note};

_TrackerValueSet _$TrackerValueSetFromJson(Map<String, dynamic> json) =>
    _TrackerValueSet(
      value: (json['value'] as num).toDouble(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$TrackerValueSetToJson(_TrackerValueSet instance) =>
    <String, dynamic>{'value': instance.value, 'note': instance.note};
