import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/models/reactions_summary.dart';
import 'package:upfler_mobile/features/social/models/user_reactions.dart';

part 'reaction_toggle_response.freezed.dart';
part 'reaction_toggle_response.g.dart';

@freezed
abstract class ReactionToggleResponse with _$ReactionToggleResponse {
  const factory ReactionToggleResponse({
    @JsonKey(name: 'post_id') required String postId,
    @JsonKey(name: 'reaction_type') required ReactionType reactionType,
    @JsonKey(name: 'is_active') required bool isActive,
    required ReactionsSummary reactions,
    @JsonKey(name: 'user_reactions') required UserReactions userReactions,
  }) = _ReactionToggleResponse;

  factory ReactionToggleResponse.fromJson(Map<String, dynamic> json) =>
      _$ReactionToggleResponseFromJson(json);
}
