// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LearningDetail _$LearningDetailFromJson(Map<String, dynamic> json) =>
    _LearningDetail(
      id: json['id'] as String,
      title: json['title'] as String,
      takeaway: json['takeaway'] as String?,
      category: json['category'] as String?,
      publishingType: $enumDecodeNullable(
        _$PublishingTypeEnumMap,
        json['publishing_type'],
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      author: PostAuthor.fromJson(json['author'] as Map<String, dynamic>),
      isOwner: json['is_owner'] as bool? ?? false,
    );

Map<String, dynamic> _$LearningDetailToJson(_LearningDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'takeaway': instance.takeaway,
      'category': instance.category,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType],
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'author': instance.author,
      'is_owner': instance.isOwner,
    };

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};
