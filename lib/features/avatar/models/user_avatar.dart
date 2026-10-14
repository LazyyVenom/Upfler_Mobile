import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_avatar.freezed.dart';
part 'user_avatar.g.dart';

@freezed
abstract class UserAvatar with _$UserAvatar {
  const factory UserAvatar({
    required Map<String, dynamic> loadout,
    @JsonKey(name: 'svg_data') required String svgData,
    required int version,
  }) = _UserAvatar;

  factory UserAvatar.fromJson(Map<String, dynamic> json) =>
      _$UserAvatarFromJson(json);
}
