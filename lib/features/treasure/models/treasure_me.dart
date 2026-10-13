import 'package:freezed_annotation/freezed_annotation.dart';

part 'treasure_me.freezed.dart';
part 'treasure_me.g.dart';

@freezed
abstract class TreasureMe with _$TreasureMe {
  const factory TreasureMe({
    @JsonKey(name: 'chest_counts') required Map<String, int> chestCounts,
    @JsonKey(name: 'card_counts') required Map<String, int> cardCounts,
    @JsonKey(name: 'unlocked_card_ids') required List<String> unlockedCardIds,
    required TreasureStats stats,
    @JsonKey(name: 'can_claim_daily') required bool canClaimDaily,
  }) = _TreasureMe;

  factory TreasureMe.fromJson(Map<String, dynamic> json) =>
      _$TreasureMeFromJson(json);
}

@freezed
abstract class TreasureStats with _$TreasureStats {
  const factory TreasureStats({
    @JsonKey(name: 'total_chests_opened') required int totalChestsOpened,
    @JsonKey(name: 'total_cards_collected') required int totalCardsCollected,
  }) = _TreasureStats;

  factory TreasureStats.fromJson(Map<String, dynamic> json) =>
      _$TreasureStatsFromJson(json);
}
