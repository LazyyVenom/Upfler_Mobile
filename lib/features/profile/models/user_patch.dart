import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/profile/models/account_enums.dart';

part 'user_patch.freezed.dart';
part 'user_patch.g.dart';

@freezed
abstract class UserPatch with _$UserPatch {
  const factory UserPatch({
    @JsonKey(includeIfNull: false) String? email,
    @JsonKey(includeIfNull: false) String? username,
    @JsonKey(name: 'first_name', includeIfNull: false) String? firstName,
    @JsonKey(name: 'last_name', includeIfNull: false) String? lastName,
    @JsonKey(includeIfNull: false) String? bio,
    @JsonKey(name: 'country_code', includeIfNull: false) String? countryCode,
    @JsonKey(name: 'accent_color', includeIfNull: false)
    AccentColor? accentColor,
    @JsonKey(includeIfNull: false) UserTheme? theme,
    @JsonKey(includeIfNull: false) String? timezone,
  }) = _UserPatch;

  factory UserPatch.fromJson(Map<String, dynamic> json) =>
      _$UserPatchFromJson(json);
}
