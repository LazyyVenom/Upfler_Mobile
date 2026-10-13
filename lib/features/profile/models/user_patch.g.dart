// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPatch _$UserPatchFromJson(Map<String, dynamic> json) => _UserPatch(
  email: json['email'] as String?,
  username: json['username'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  bio: json['bio'] as String?,
  countryCode: json['country_code'] as String?,
  accentColor: $enumDecodeNullable(_$AccentColorEnumMap, json['accent_color']),
  theme: $enumDecodeNullable(_$UserThemeEnumMap, json['theme']),
  timezone: json['timezone'] as String?,
);

Map<String, dynamic> _$UserPatchToJson(_UserPatch instance) =>
    <String, dynamic>{
      'email': ?instance.email,
      'username': ?instance.username,
      'first_name': ?instance.firstName,
      'last_name': ?instance.lastName,
      'bio': ?instance.bio,
      'country_code': ?instance.countryCode,
      'accent_color': ?_$AccentColorEnumMap[instance.accentColor],
      'theme': ?_$UserThemeEnumMap[instance.theme],
      'timezone': ?instance.timezone,
    };

const _$AccentColorEnumMap = {
  AccentColor.zinc: 'zinc',
  AccentColor.indigo: 'indigo',
  AccentColor.violet: 'violet',
  AccentColor.blue: 'blue',
  AccentColor.cyan: 'cyan',
  AccentColor.emerald: 'emerald',
  AccentColor.amber: 'amber',
  AccentColor.rose: 'rose',
};

const _$UserThemeEnumMap = {
  UserTheme.light: 'light',
  UserTheme.dark: 'dark',
  UserTheme.system: 'system',
};
