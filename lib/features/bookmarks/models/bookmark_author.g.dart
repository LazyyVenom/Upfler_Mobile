// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_author.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookmarkAuthor _$BookmarkAuthorFromJson(Map<String, dynamic> json) =>
    _BookmarkAuthor(
      username: json['username'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
    );

Map<String, dynamic> _$BookmarkAuthorToJson(_BookmarkAuthor instance) =>
    <String, dynamic>{
      'username': instance.username,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
    };
