// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_author.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostAuthor _$PostAuthorFromJson(Map<String, dynamic> json) => _PostAuthor(
  username: json['username'] as String,
  name: json['name'] as String,
  avatarUrl: json['avatar_url'] as String?,
  level: (json['level'] as num?)?.toInt() ?? 1,
  tierName: json['tier_name'] as String? ?? 'Stray',
);

Map<String, dynamic> _$PostAuthorToJson(_PostAuthor instance) =>
    <String, dynamic>{
      'username': instance.username,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
      'level': instance.level,
      'tier_name': instance.tierName,
    };
