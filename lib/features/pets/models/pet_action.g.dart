// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_action.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PetAction _$PetActionFromJson(Map<String, dynamic> json) => _PetAction(
  pet: Pet.fromJson(json['pet'] as Map<String, dynamic>),
  treats: (json['treats'] as num).toInt(),
  rewarded: json['rewarded'] as bool,
  leveledUp: json['leveled_up'] as bool,
);

Map<String, dynamic> _$PetActionToJson(_PetAction instance) =>
    <String, dynamic>{
      'pet': instance.pet,
      'treats': instance.treats,
      'rewarded': instance.rewarded,
      'leveled_up': instance.leveledUp,
    };
