// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_claim.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyClaim _$DailyClaimFromJson(Map<String, dynamic> json) =>
    _DailyClaim(tier: $enumDecode(_$ChestTierEnumMap, json['tier']));

Map<String, dynamic> _$DailyClaimToJson(_DailyClaim instance) =>
    <String, dynamic>{'tier': _$ChestTierEnumMap[instance.tier]!};

const _$ChestTierEnumMap = {
  ChestTier.wooden: 'WOODEN',
  ChestTier.iron: 'IRON',
  ChestTier.gold: 'GOLD',
};
