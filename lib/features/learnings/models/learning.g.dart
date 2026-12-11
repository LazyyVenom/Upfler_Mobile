// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Learning _$LearningFromJson(Map<String, dynamic> json) => _Learning(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  title: json['title'] as String,
  takeaway: json['takeaway'] as String?,
  category: json['category'] as String?,
  publishingType: $enumDecodeNullable(
    _$PublishingTypeEnumMap,
    json['publishing_type'],
  ),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  rewards: json['rewards'] == null
      ? null
      : RewardSummary.fromJson(json['rewards'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LearningToJson(_Learning instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'title': instance.title,
  'takeaway': instance.takeaway,
  'category': instance.category,
  'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'rewards': instance.rewards,
};

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};

_LearningCreate _$LearningCreateFromJson(Map<String, dynamic> json) =>
    _LearningCreate(
      title: json['title'] as String,
      takeaway: json['takeaway'] as String?,
      category: json['category'] as String?,
      publishingType: $enumDecodeNullable(
        _$PublishingTypeEnumMap,
        json['publishing_type'],
      ),
    );

Map<String, dynamic> _$LearningCreateToJson(_LearningCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'takeaway': instance.takeaway,
      'category': instance.category,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
    };

_LearningUpdate _$LearningUpdateFromJson(Map<String, dynamic> json) =>
    _LearningUpdate(
      title: json['title'] as String?,
      takeaway: json['takeaway'] as String?,
      category: json['category'] as String?,
      publishingType: $enumDecodeNullable(
        _$PublishingTypeEnumMap,
        json['publishing_type'],
      ),
    );

Map<String, dynamic> _$LearningUpdateToJson(_LearningUpdate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'takeaway': instance.takeaway,
      'category': instance.category,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
    };
