// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction_toggle_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReactionToggleRequest _$ReactionToggleRequestFromJson(
  Map<String, dynamic> json,
) => _ReactionToggleRequest(
  reactionType: $enumDecode(_$ReactionTypeEnumMap, json['reaction_type']),
);

Map<String, dynamic> _$ReactionToggleRequestToJson(
  _ReactionToggleRequest instance,
) => <String, dynamic>{
  'reaction_type': _$ReactionTypeEnumMap[instance.reactionType]!,
};

const _$ReactionTypeEnumMap = {
  ReactionType.fire: 'FIRE',
  ReactionType.clap: 'CLAP',
  ReactionType.rocket: 'ROCKET',
  ReactionType.inspired: 'INSPIRED',
};
