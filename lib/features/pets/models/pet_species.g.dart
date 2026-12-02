// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_species.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PetSpecies _$PetSpeciesFromJson(Map<String, dynamic> json) => _PetSpecies(
  id: json['id'] as String,
  name: json['name'] as String,
  title: json['title'] as String?,
  description: json['description'] as String?,
  perk: json['perk'] as String?,
  adoptCost: (json['adopt_cost'] as num).toInt(),
);

Map<String, dynamic> _$PetSpeciesToJson(_PetSpecies instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'title': instance.title,
      'description': instance.description,
      'perk': instance.perk,
      'adopt_cost': instance.adoptCost,
    };
