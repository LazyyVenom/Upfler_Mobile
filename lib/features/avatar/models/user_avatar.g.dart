// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_avatar.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserAvatar _$UserAvatarFromJson(Map<String, dynamic> json) => _UserAvatar(
  loadout: json['loadout'] as Map<String, dynamic>,
  svgData: json['svg_data'] as String,
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$UserAvatarToJson(_UserAvatar instance) =>
    <String, dynamic>{
      'loadout': instance.loadout,
      'svg_data': instance.svgData,
      'version': instance.version,
    };
