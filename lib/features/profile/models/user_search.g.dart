// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSearch _$UserSearchFromJson(Map<String, dynamic> json) => _UserSearch(
  username: json['username'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  avatarUrl: json['avatar_url'] as String?,
);

Map<String, dynamic> _$UserSearchToJson(_UserSearch instance) =>
    <String, dynamic>{
      'username': instance.username,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar_url': instance.avatarUrl,
    };
