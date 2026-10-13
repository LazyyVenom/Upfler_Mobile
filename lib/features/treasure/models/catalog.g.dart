// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TreasureCatalog _$TreasureCatalogFromJson(Map<String, dynamic> json) =>
    _TreasureCatalog(
      chests: (json['chests'] as List<dynamic>)
          .map((e) => ChestConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      cards: (json['cards'] as List<dynamic>)
          .map((e) => CatalogCard.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TreasureCatalogToJson(_TreasureCatalog instance) =>
    <String, dynamic>{'chests': instance.chests, 'cards': instance.cards};

_ChestConfig _$ChestConfigFromJson(Map<String, dynamic> json) => _ChestConfig(
  tier: $enumDecode(_$ChestTierEnumMap, json['tier']),
  skinCards: (json['skin_cards'] as num).toInt(),
  petCards: (json['pet_cards'] as num).toInt(),
);

Map<String, dynamic> _$ChestConfigToJson(_ChestConfig instance) =>
    <String, dynamic>{
      'tier': _$ChestTierEnumMap[instance.tier]!,
      'skin_cards': instance.skinCards,
      'pet_cards': instance.petCards,
    };

const _$ChestTierEnumMap = {
  ChestTier.wooden: 'WOODEN',
  ChestTier.iron: 'IRON',
  ChestTier.gold: 'GOLD',
};

_CatalogCard _$CatalogCardFromJson(Map<String, dynamic> json) => _CatalogCard(
  id: json['id'] as String,
  name: json['name'] as String,
  category: json['category'] as String,
  slot: json['slot'] as String?,
  targetValue: json['target_value'] as String?,
  requiredCount: (json['required_count'] as num).toInt(),
);

Map<String, dynamic> _$CatalogCardToJson(_CatalogCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'slot': instance.slot,
      'target_value': instance.targetValue,
      'required_count': instance.requiredCount,
    };
