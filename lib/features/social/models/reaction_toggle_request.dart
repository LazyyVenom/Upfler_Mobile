import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';

part 'reaction_toggle_request.freezed.dart';
part 'reaction_toggle_request.g.dart';

@freezed
abstract class ReactionToggleRequest with _$ReactionToggleRequest {
  const factory ReactionToggleRequest({
    @JsonKey(name: 'reaction_type') required ReactionType reactionType,
  }) = _ReactionToggleRequest;

  factory ReactionToggleRequest.fromJson(Map<String, dynamic> json) =>
      _$ReactionToggleRequestFromJson(json);
}
