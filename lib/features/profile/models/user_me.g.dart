// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_me.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserMe _$UserMeFromJson(Map<String, dynamic> json) => _UserMe(
  email: json['email'] as String,
  username: json['username'] as String?,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  bio: json['bio'] as String?,
  avatarUrl: json['avatar_url'] as String?,
  countryCode: json['country_code'] as String?,
  xpPoints: (json['xp_points'] as num).toInt(),
  accentColor: json['accent_color'] as String?,
  theme: json['theme'] as String?,
  timezone: json['timezone'] as String? ?? 'UTC',
  hasPassword: json['has_password'] as bool? ?? false,
  socialProfiles:
      (json['social_profiles'] as List<dynamic>?)
          ?.map((e) => SocialProfile.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SocialProfile>[],
);

Map<String, dynamic> _$UserMeToJson(_UserMe instance) => <String, dynamic>{
  'email': instance.email,
  'username': instance.username,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'bio': instance.bio,
  'avatar_url': instance.avatarUrl,
  'country_code': instance.countryCode,
  'xp_points': instance.xpPoints,
  'accent_color': instance.accentColor,
  'theme': instance.theme,
  'timezone': instance.timezone,
  'has_password': instance.hasPassword,
  'social_profiles': instance.socialProfiles,
};
