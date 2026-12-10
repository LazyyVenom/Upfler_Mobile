// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedPost _$FeedPostFromJson(Map<String, dynamic> json) => _FeedPost(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  title: json['title'] as String?,
  content: json['content'] as String,
  publishingType: $enumDecode(_$PublishingTypeEnumMap, json['publishing_type']),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  attachments:
      (json['attachments'] as List<dynamic>?)
          ?.map((e) => PostAttachment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  author: PostAuthor.fromJson(json['author'] as Map<String, dynamic>),
  reactions: json['reactions'] == null
      ? const ReactionsSummary()
      : ReactionsSummary.fromJson(json['reactions'] as Map<String, dynamic>),
  userReactions: json['user_reactions'] == null
      ? const UserReactions()
      : UserReactions.fromJson(json['user_reactions'] as Map<String, dynamic>),
  isBookmarked: json['is_bookmarked'] as bool? ?? false,
  commentsCount: (json['comments_count'] as num?)?.toInt() ?? 0,
  mentions:
      (json['mentions'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$FeedPostToJson(_FeedPost instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'title': instance.title,
  'content': instance.content,
  'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'attachments': instance.attachments,
  'author': instance.author,
  'reactions': instance.reactions,
  'user_reactions': instance.userReactions,
  'is_bookmarked': instance.isBookmarked,
  'comments_count': instance.commentsCount,
  'mentions': instance.mentions,
};

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};
