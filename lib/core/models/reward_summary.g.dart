// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RewardSummary _$RewardSummaryFromJson(Map<String, dynamic> json) =>
    _RewardSummary(
      xp: (json['xp'] as num).toInt(),
      treats: (json['treats'] as num).toInt(),
      petXp: (json['pet_xp'] as num).toInt(),
      chestTier: json['chest_tier'] as String?,
      leveledUp: json['leveled_up'] as bool? ?? false,
      newLevel: (json['new_level'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RewardSummaryToJson(_RewardSummary instance) =>
    <String, dynamic>{
      'xp': instance.xp,
      'treats': instance.treats,
      'pet_xp': instance.petXp,
      'chest_tier': instance.chestTier,
      'leveled_up': instance.leveledUp,
      'new_level': instance.newLevel,
    };
