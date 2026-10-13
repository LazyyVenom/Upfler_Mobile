import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_species.freezed.dart';
part 'pet_species.g.dart';

@freezed
abstract class PetSpecies with _$PetSpecies {
  const factory PetSpecies({
    required String id,
    required String name,
    String? title,
    String? description,
    String? perk,
    @JsonKey(name: 'starter_available') required bool starterAvailable,
    @JsonKey(name: 'unlock_card_id') String? unlockCardId,
    @JsonKey(name: 'is_unlocked') required bool isUnlocked,
  }) = _PetSpecies;

  factory PetSpecies.fromJson(Map<String, dynamic> json) =>
      _$PetSpeciesFromJson(json);
}
