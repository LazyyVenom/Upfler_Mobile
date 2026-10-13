// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Goal _$GoalFromJson(Map<String, dynamic> json) => _Goal(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  quote: json['quote'] as String?,
  publishingType: $enumDecode(_$PublishingTypeEnumMap, json['publishing_type']),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$GoalToJson(_Goal instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'quote': instance.quote,
  'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
  'created_at': instance.createdAt.toIso8601String(),
};

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};

_GoalCreate _$GoalCreateFromJson(Map<String, dynamic> json) => _GoalCreate(
  title: json['title'] as String,
  description: json['description'] as String?,
  quote: json['quote'] as String?,
  publishingType: $enumDecode(_$PublishingTypeEnumMap, json['publishing_type']),
);

Map<String, dynamic> _$GoalCreateToJson(_GoalCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'quote': instance.quote,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
    };

_GoalUpdate _$GoalUpdateFromJson(Map<String, dynamic> json) => _GoalUpdate(
  title: json['title'] as String?,
  description: json['description'] as String?,
  quote: json['quote'] as String?,
  publishingType: $enumDecodeNullable(
    _$PublishingTypeEnumMap,
    json['publishing_type'],
  ),
);

Map<String, dynamic> _$GoalUpdateToJson(_GoalUpdate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'quote': instance.quote,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
    };
