import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';
import 'package:upfler_mobile/features/profile/models/social_profile.dart';

part 'public_profile.freezed.dart';
part 'public_profile.g.dart';

@freezed
abstract class PublicProfile with _$PublicProfile {
  const factory PublicProfile({
    required String name,
    required String username,
    String? bio,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'country_code') String? countryCode,
    @Default(false) bool mine,
    @Default(0) int followers,
    @Default(0) int following,
    @JsonKey(name: 'follows_you') @Default(false) bool followsYou,
    @JsonKey(name: 'you_follow') @Default(false) bool youFollow,
    @Default(<Category>[]) List<Category> interests,
    @JsonKey(name: 'social_profiles')
    @Default(<SocialProfile>[])
    List<SocialProfile> socialProfiles,
  }) = _PublicProfile;

  factory PublicProfile.fromJson(Map<String, dynamic> json) =>
      _$PublicProfileFromJson(json);
}
