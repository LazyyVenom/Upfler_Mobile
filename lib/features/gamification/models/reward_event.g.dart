// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RewardEvent _$RewardEventFromJson(Map<String, dynamic> json) => _RewardEvent(
  sourceType: json['source_type'] as String,
  sourceId: json['source_id'] as String,
  xp: (json['xp'] as num).toInt(),
  treats: (json['treats'] as num).toInt(),
  petXp: (json['pet_xp'] as num).toInt(),
  chestTier: json['chest_tier'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$RewardEventToJson(_RewardEvent instance) =>
    <String, dynamic>{
      'source_type': instance.sourceType,
      'source_id': instance.sourceId,
      'xp': instance.xp,
      'treats': instance.treats,
      'pet_xp': instance.petXp,
      'chest_tier': instance.chestTier,
      'created_at': instance.createdAt.toIso8601String(),
    };
