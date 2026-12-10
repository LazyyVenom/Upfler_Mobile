// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostComment _$PostCommentFromJson(Map<String, dynamic> json) => _PostComment(
  id: json['id'] as String,
  postId: json['post_id'] as String,
  content: json['content'] as String,
  mentions:
      (json['mentions'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  createdAt: DateTime.parse(json['created_at'] as String),
  author: PostAuthor.fromJson(json['author'] as Map<String, dynamic>),
  canDelete: json['can_delete'] as bool? ?? false,
);

Map<String, dynamic> _$PostCommentToJson(_PostComment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'post_id': instance.postId,
      'content': instance.content,
      'mentions': instance.mentions,
      'created_at': instance.createdAt.toIso8601String(),
      'author': instance.author,
      'can_delete': instance.canDelete,
    };
