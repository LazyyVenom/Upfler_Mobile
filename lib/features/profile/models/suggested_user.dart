import 'package:freezed_annotation/freezed_annotation.dart';

part 'suggested_user.freezed.dart';
part 'suggested_user.g.dart';

@freezed
abstract class SuggestedUser with _$SuggestedUser {
  const factory SuggestedUser({
    required String username,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    String? bio,
    @JsonKey(name: 'xp_points') @Default(0) int xpPoints,
  }) = _SuggestedUser;

  factory SuggestedUser.fromJson(Map<String, dynamic> json) =>
      _$SuggestedUserFromJson(json);
}
