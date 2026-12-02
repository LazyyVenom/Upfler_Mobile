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
    @JsonKey(name: 'adopt_cost') required int adoptCost,
  }) = _PetSpecies;

  factory PetSpecies.fromJson(Map<String, dynamic> json) =>
      _$PetSpeciesFromJson(json);
}
