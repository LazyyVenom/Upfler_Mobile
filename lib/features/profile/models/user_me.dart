import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/profile/models/social_profile.dart';

part 'user_me.freezed.dart';
part 'user_me.g.dart';

@freezed
abstract class UserMe with _$UserMe {
  const factory UserMe({
    required String email,
    String? username,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') String? lastName,
    String? bio,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'country_code') String? countryCode,
    @JsonKey(name: 'xp_points') required int xpPoints,
    @JsonKey(name: 'accent_color') String? accentColor,
    String? theme,
    @Default('UTC') String timezone,
    @JsonKey(name: 'has_password') @Default(false) bool hasPassword,
    @JsonKey(name: 'social_profiles')
    @Default(<SocialProfile>[])
    List<SocialProfile> socialProfiles,
  }) = _UserMe;

  factory UserMe.fromJson(Map<String, dynamic> json) => _$UserMeFromJson(json);
}
