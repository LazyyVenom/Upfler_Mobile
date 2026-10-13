// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_profile_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SocialProfileItem _$SocialProfileItemFromJson(Map<String, dynamic> json) =>
    _SocialProfileItem(
      platform: $enumDecode(_$SocialPlatformEnumMap, json['platform']),
      url: json['url'] as String,
    );

Map<String, dynamic> _$SocialProfileItemToJson(_SocialProfileItem instance) =>
    <String, dynamic>{
      'platform': _$SocialPlatformEnumMap[instance.platform]!,
      'url': instance.url,
    };

const _$SocialPlatformEnumMap = {
  SocialPlatform.github: 'GITHUB',
  SocialPlatform.twitter: 'TWITTER',
  SocialPlatform.linkedin: 'LINKEDIN',
  SocialPlatform.website: 'WEBSITE',
};
