import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';

part 'pets_me.freezed.dart';
part 'pets_me.g.dart';

@freezed
abstract class PetsMe with _$PetsMe {
  const factory PetsMe({
    required List<Pet> pets,
    required int treats,
    @JsonKey(name: 'visited_today') required bool visitedToday,
    Quote? quote,
  }) = _PetsMe;

  factory PetsMe.fromJson(Map<String, dynamic> json) => _$PetsMeFromJson(json);
}
