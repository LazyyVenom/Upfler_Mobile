import 'package:freezed_annotation/freezed_annotation.dart';

part 'reward_event.freezed.dart';
part 'reward_event.g.dart';

@freezed
abstract class RewardEvent with _$RewardEvent {
  const factory RewardEvent({
    @JsonKey(name: 'source_type') required String sourceType,
    @JsonKey(name: 'source_id') required String sourceId,
    required int xp,
    required int treats,
    @JsonKey(name: 'pet_xp') required int petXp,
    @JsonKey(name: 'chest_tier') String? chestTier,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _RewardEvent;

  factory RewardEvent.fromJson(Map<String, dynamic> json) =>
      _$RewardEventFromJson(json);
}
