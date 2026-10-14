import 'package:freezed_annotation/freezed_annotation.dart';

part 'reward_summary.freezed.dart';
part 'reward_summary.g.dart';

@freezed
abstract class RewardSummary with _$RewardSummary {
  const factory RewardSummary({
    required int xp,
    required int treats,
    @JsonKey(name: 'pet_xp') required int petXp,
    @JsonKey(name: 'chest_tier') String? chestTier,
    @JsonKey(name: 'leveled_up') @Default(false) bool leveledUp,
    @JsonKey(name: 'new_level') int? newLevel,
  }) = _RewardSummary;

  factory RewardSummary.fromJson(Map<String, dynamic> json) =>
      _$RewardSummaryFromJson(json);
}

extension RewardSummaryChest on RewardSummary {
  bool get hasChest => chestTier?.isNotEmpty ?? false;
}
