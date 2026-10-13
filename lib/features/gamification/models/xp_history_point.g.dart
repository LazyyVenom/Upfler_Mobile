// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'xp_history_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_XpHistoryPoint _$XpHistoryPointFromJson(Map<String, dynamic> json) =>
    _XpHistoryPoint(
      date: json['date'] as String,
      xp: (json['xp'] as num).toInt(),
    );

Map<String, dynamic> _$XpHistoryPointToJson(_XpHistoryPoint instance) =>
    <String, dynamic>{'date': instance.date, 'xp': instance.xp};
