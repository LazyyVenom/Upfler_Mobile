import 'package:freezed_annotation/freezed_annotation.dart';

part 'password_change.freezed.dart';
part 'password_change.g.dart';

@freezed
abstract class PasswordChange with _$PasswordChange {
  const factory PasswordChange({
    @JsonKey(name: 'current_password', includeIfNull: false)
    String? currentPassword,
    @JsonKey(name: 'new_password') required String newPassword,
  }) = _PasswordChange;

  factory PasswordChange.fromJson(Map<String, dynamic> json) =>
      _$PasswordChangeFromJson(json);
}
