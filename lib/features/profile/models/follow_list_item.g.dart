// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FollowListItem _$FollowListItemFromJson(Map<String, dynamic> json) =>
    _FollowListItem(
      username: json['username'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      youFollow: json['you_follow'] as bool? ?? false,
      followsYou: json['follows_you'] as bool? ?? false,
    );

Map<String, dynamic> _$FollowListItemToJson(_FollowListItem instance) =>
    <String, dynamic>{
      'username': instance.username,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
      'you_follow': instance.youFollow,
      'follows_you': instance.followsYou,
    };
