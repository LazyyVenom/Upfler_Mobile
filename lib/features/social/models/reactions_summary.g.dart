// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reactions_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReactionsSummary _$ReactionsSummaryFromJson(Map<String, dynamic> json) =>
    _ReactionsSummary(
      fire: (json['fire'] as num?)?.toInt() ?? 0,
      clap: (json['clap'] as num?)?.toInt() ?? 0,
      rocket: (json['rocket'] as num?)?.toInt() ?? 0,
      inspired: (json['inspired'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ReactionsSummaryToJson(_ReactionsSummary instance) =>
    <String, dynamic>{
      'fire': instance.fire,
      'clap': instance.clap,
      'rocket': instance.rocket,
      'inspired': instance.inspired,
    };
