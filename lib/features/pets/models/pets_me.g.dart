// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pets_me.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PetsMe _$PetsMeFromJson(Map<String, dynamic> json) => _PetsMe(
  pets: (json['pets'] as List<dynamic>)
      .map((e) => Pet.fromJson(e as Map<String, dynamic>))
      .toList(),
  treats: (json['treats'] as num).toInt(),
  visitedToday: json['visited_today'] as bool,
  quote: json['quote'] == null
      ? null
      : Quote.fromJson(json['quote'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PetsMeToJson(_PetsMe instance) => <String, dynamic>{
  'pets': instance.pets,
  'treats': instance.treats,
  'visited_today': instance.visitedToday,
  'quote': instance.quote,
};
