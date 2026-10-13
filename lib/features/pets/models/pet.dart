import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet.freezed.dart';
part 'pet.g.dart';

@freezed
abstract class Pet with _$Pet {
  const factory Pet({
    required String id,
    @JsonKey(name: 'species_id') required String speciesId,
    required String nickname,
    @JsonKey(name: 'is_primary') required bool isPrimary,
    required int level,
    required int xp,
    required int vitality,
    @JsonKey(name: 'bond_points') required int bondPoints,
    @JsonKey(name: 'wisdom_points') required int wisdomPoints,
    @JsonKey(name: 'spirit_points') required int spiritPoints,
    @JsonKey(name: 'last_fed_at') DateTime? lastFedAt,
    @JsonKey(name: 'last_interacted_at') DateTime? lastInteractedAt,
    @JsonKey(name: 'unlocked_at') required DateTime unlockedAt,
  }) = _Pet;

  factory Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);
}
