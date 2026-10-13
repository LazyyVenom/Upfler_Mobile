import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';

part 'pet_action.freezed.dart';
part 'pet_action.g.dart';

@freezed
abstract class PetAction with _$PetAction {
  const factory PetAction({
    required Pet pet,
    required int treats,
    required bool rewarded,
    @JsonKey(name: 'leveled_up') required bool leveledUp,
  }) = _PetAction;

  factory PetAction.fromJson(Map<String, dynamic> json) =>
      _$PetActionFromJson(json);
}
