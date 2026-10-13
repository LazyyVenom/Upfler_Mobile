// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pet _$PetFromJson(Map<String, dynamic> json) => _Pet(
  id: json['id'] as String,
  speciesId: json['species_id'] as String,
  nickname: json['nickname'] as String,
  isPrimary: json['is_primary'] as bool,
  level: (json['level'] as num).toInt(),
  xp: (json['xp'] as num).toInt(),
  vitality: (json['vitality'] as num).toInt(),
  bondPoints: (json['bond_points'] as num).toInt(),
  wisdomPoints: (json['wisdom_points'] as num).toInt(),
  spiritPoints: (json['spirit_points'] as num).toInt(),
  lastFedAt: json['last_fed_at'] == null
      ? null
      : DateTime.parse(json['last_fed_at'] as String),
  lastInteractedAt: json['last_interacted_at'] == null
      ? null
      : DateTime.parse(json['last_interacted_at'] as String),
  unlockedAt: DateTime.parse(json['unlocked_at'] as String),
);

Map<String, dynamic> _$PetToJson(_Pet instance) => <String, dynamic>{
  'id': instance.id,
  'species_id': instance.speciesId,
  'nickname': instance.nickname,
  'is_primary': instance.isPrimary,
  'level': instance.level,
  'xp': instance.xp,
  'vitality': instance.vitality,
  'bond_points': instance.bondPoints,
  'wisdom_points': instance.wisdomPoints,
  'spirit_points': instance.spiritPoints,
  'last_fed_at': instance.lastFedAt?.toIso8601String(),
  'last_interacted_at': instance.lastInteractedAt?.toIso8601String(),
  'unlocked_at': instance.unlockedAt.toIso8601String(),
};
