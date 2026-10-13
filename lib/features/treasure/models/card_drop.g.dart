// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_drop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardDrop _$CardDropFromJson(Map<String, dynamic> json) => _CardDrop(
  cardId: json['card_id'] as String,
  count: (json['count'] as num).toInt(),
  isNewUnlock: json['is_new_unlock'] as bool,
);

Map<String, dynamic> _$CardDropToJson(_CardDrop instance) => <String, dynamic>{
  'card_id': instance.cardId,
  'count': instance.count,
  'is_new_unlock': instance.isNewUnlock,
};
