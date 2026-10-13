// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'treasure_me.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TreasureMe _$TreasureMeFromJson(Map<String, dynamic> json) => _TreasureMe(
  chestCounts: Map<String, int>.from(json['chest_counts'] as Map),
  cardCounts: Map<String, int>.from(json['card_counts'] as Map),
  unlockedCardIds: (json['unlocked_card_ids'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  stats: TreasureStats.fromJson(json['stats'] as Map<String, dynamic>),
  canClaimDaily: json['can_claim_daily'] as bool,
);

Map<String, dynamic> _$TreasureMeToJson(_TreasureMe instance) =>
    <String, dynamic>{
      'chest_counts': instance.chestCounts,
      'card_counts': instance.cardCounts,
      'unlocked_card_ids': instance.unlockedCardIds,
      'stats': instance.stats,
      'can_claim_daily': instance.canClaimDaily,
    };

_TreasureStats _$TreasureStatsFromJson(Map<String, dynamic> json) =>
    _TreasureStats(
      totalChestsOpened: (json['total_chests_opened'] as num).toInt(),
      totalCardsCollected: (json['total_cards_collected'] as num).toInt(),
    );

Map<String, dynamic> _$TreasureStatsToJson(_TreasureStats instance) =>
    <String, dynamic>{
      'total_chests_opened': instance.totalChestsOpened,
      'total_cards_collected': instance.totalCardsCollected,
    };
