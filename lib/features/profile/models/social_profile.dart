import 'package:freezed_annotation/freezed_annotation.dart';

part 'social_profile.freezed.dart';
part 'social_profile.g.dart';

@freezed
abstract class SocialProfile with _$SocialProfile {
  const factory SocialProfile({
    required String id,
    required String platform,
    required String url,
  }) = _SocialProfile;

  factory SocialProfile.fromJson(Map<String, dynamic> json) =>
      _$SocialProfileFromJson(json);
}
