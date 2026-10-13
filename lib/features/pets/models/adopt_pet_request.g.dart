// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adopt_pet_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdoptPetRequest _$AdoptPetRequestFromJson(Map<String, dynamic> json) =>
    _AdoptPetRequest(
      speciesId: json['species_id'] as String,
      nickname: json['nickname'] as String?,
      method: $enumDecode(_$AdoptMethodEnumMap, json['method']),
    );

Map<String, dynamic> _$AdoptPetRequestToJson(_AdoptPetRequest instance) =>
    <String, dynamic>{
      'species_id': instance.speciesId,
      'nickname': ?instance.nickname,
      'method': _$AdoptMethodEnumMap[instance.method]!,
    };

const _$AdoptMethodEnumMap = {
  AdoptMethod.treats: 'TREATS',
  AdoptMethod.cards: 'CARDS',
};
