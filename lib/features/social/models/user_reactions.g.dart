// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_reactions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserReactions _$UserReactionsFromJson(Map<String, dynamic> json) =>
    _UserReactions(
      fire: json['fire'] as bool? ?? false,
      clap: json['clap'] as bool? ?? false,
      rocket: json['rocket'] as bool? ?? false,
      inspired: json['inspired'] as bool? ?? false,
    );

Map<String, dynamic> _$UserReactionsToJson(_UserReactions instance) =>
    <String, dynamic>{
      'fire': instance.fire,
      'clap': instance.clap,
      'rocket': instance.rocket,
      'inspired': instance.inspired,
    };
