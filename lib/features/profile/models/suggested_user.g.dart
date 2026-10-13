// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'suggested_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SuggestedUser _$SuggestedUserFromJson(Map<String, dynamic> json) =>
    _SuggestedUser(
      username: json['username'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      bio: json['bio'] as String?,
      xpPoints: (json['xp_points'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SuggestedUserToJson(_SuggestedUser instance) =>
    <String, dynamic>{
      'username': instance.username,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
      'bio': instance.bio,
      'xp_points': instance.xpPoints,
    };
