// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'xp_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_XpStatus _$XpStatusFromJson(Map<String, dynamic> json) => _XpStatus(
  xp: (json['xp'] as num).toInt(),
  level: (json['level'] as num).toInt(),
  requiredXp: (json['required_xp'] as num).toInt(),
  levelName: json['level_name'] as String,
  tier: json['tier'] as String,
  currentLevelXp: (json['current_level_xp'] as num).toInt(),
  nextLevelXp: (json['next_level_xp'] as num?)?.toInt(),
  xpIntoLevel: (json['xp_into_level'] as num).toInt(),
  xpForNextLevel: (json['xp_for_next_level'] as num?)?.toInt(),
  isMaxLevel: json['is_max_level'] as bool,
);

Map<String, dynamic> _$XpStatusToJson(_XpStatus instance) => <String, dynamic>{
  'xp': instance.xp,
  'level': instance.level,
  'required_xp': instance.requiredXp,
  'level_name': instance.levelName,
  'tier': instance.tier,
  'current_level_xp': instance.currentLevelXp,
  'next_level_xp': instance.nextLevelXp,
  'xp_into_level': instance.xpIntoLevel,
  'xp_for_next_level': instance.xpForNextLevel,
  'is_max_level': instance.isMaxLevel,
};
