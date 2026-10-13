// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction_toggle_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReactionToggleResponse _$ReactionToggleResponseFromJson(
  Map<String, dynamic> json,
) => _ReactionToggleResponse(
  postId: json['post_id'] as String,
  reactionType: $enumDecode(_$ReactionTypeEnumMap, json['reaction_type']),
  isActive: json['is_active'] as bool,
  reactions: ReactionsSummary.fromJson(
    json['reactions'] as Map<String, dynamic>,
  ),
  userReactions: UserReactions.fromJson(
    json['user_reactions'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ReactionToggleResponseToJson(
  _ReactionToggleResponse instance,
) => <String, dynamic>{
  'post_id': instance.postId,
  'reaction_type': _$ReactionTypeEnumMap[instance.reactionType]!,
  'is_active': instance.isActive,
  'reactions': instance.reactions,
  'user_reactions': instance.userReactions,
};

const _$ReactionTypeEnumMap = {
  ReactionType.fire: 'FIRE',
  ReactionType.clap: 'CLAP',
  ReactionType.rocket: 'ROCKET',
  ReactionType.inspired: 'INSPIRED',
};
