import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/profile/models/account_enums.dart';

part 'social_profile_item.freezed.dart';
part 'social_profile_item.g.dart';

@freezed
abstract class SocialProfileItem with _$SocialProfileItem {
  const factory SocialProfileItem({
    required SocialPlatform platform,
    required String url,
  }) = _SocialProfileItem;

  factory SocialProfileItem.fromJson(Map<String, dynamic> json) =>
      _$SocialProfileItemFromJson(json);
}
