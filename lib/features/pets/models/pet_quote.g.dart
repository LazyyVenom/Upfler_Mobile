// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_quote.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Quote _$QuoteFromJson(Map<String, dynamic> json) => _Quote(
  id: json['id'] as String,
  text: json['text'] as String,
  author: json['author'] as String?,
  category: json['category'] as String? ?? 'GENERAL',
);

Map<String, dynamic> _$QuoteToJson(_Quote instance) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
  'author': instance.author,
  'category': instance.category,
};

_QuotePet _$QuotePetFromJson(Map<String, dynamic> json) => _QuotePet(
  id: json['id'] as String,
  nickname: json['nickname'] as String,
  speciesId: json['species_id'] as String,
  level: (json['level'] as num).toInt(),
);

Map<String, dynamic> _$QuotePetToJson(_QuotePet instance) => <String, dynamic>{
  'id': instance.id,
  'nickname': instance.nickname,
  'species_id': instance.speciesId,
  'level': instance.level,
};

_PetQuote _$PetQuoteFromJson(Map<String, dynamic> json) => _PetQuote(
  quote: json['quote'] == null
      ? null
      : Quote.fromJson(json['quote'] as Map<String, dynamic>),
  pet: json['pet'] == null
      ? null
      : QuotePet.fromJson(json['pet'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PetQuoteToJson(_PetQuote instance) => <String, dynamic>{
  'quote': instance.quote,
  'pet': instance.pet,
};
