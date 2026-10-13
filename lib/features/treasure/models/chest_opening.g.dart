// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chest_opening.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChestOpening _$ChestOpeningFromJson(Map<String, dynamic> json) =>
    _ChestOpening(
      id: json['id'] as String,
      tier: $enumDecode(_$ChestTierEnumMap, json['tier']),
      drops: (json['drops'] as List<dynamic>)
          .map((e) => CardDrop.fromJson(e as Map<String, dynamic>))
          .toList(),
      openedAt: DateTime.parse(json['opened_at'] as String),
    );

Map<String, dynamic> _$ChestOpeningToJson(_ChestOpening instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tier': _$ChestTierEnumMap[instance.tier]!,
      'drops': instance.drops,
      'opened_at': instance.openedAt.toIso8601String(),
    };

const _$ChestTierEnumMap = {
  ChestTier.wooden: 'WOODEN',
  ChestTier.iron: 'IRON',
  ChestTier.gold: 'GOLD',
};
