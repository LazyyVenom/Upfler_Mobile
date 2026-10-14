// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookmarkItem _$BookmarkItemFromJson(Map<String, dynamic> json) =>
    _BookmarkItem(
      id: json['id'] as String,
      targetType: $enumDecode(_$BookmarkTargetEnumMap, json['target_type']),
      targetId: json['target_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      title: json['title'] as String?,
      content: json['content'] as String?,
      author: json['author'] == null
          ? null
          : NotificationActor.fromJson(json['author'] as Map<String, dynamic>),
      categoryName: json['category_name'] as String?,
    );

Map<String, dynamic> _$BookmarkItemToJson(_BookmarkItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'target_type': _$BookmarkTargetEnumMap[instance.targetType]!,
      'target_id': instance.targetId,
      'created_at': instance.createdAt.toIso8601String(),
      'title': instance.title,
      'content': instance.content,
      'author': instance.author,
      'category_name': instance.categoryName,
    };

const _$BookmarkTargetEnumMap = {
  BookmarkTarget.post: 'POST',
  BookmarkTarget.habitTemplate: 'HABIT_TEMPLATE',
};
