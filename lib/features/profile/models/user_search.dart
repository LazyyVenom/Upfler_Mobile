import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_search.freezed.dart';
part 'user_search.g.dart';

@freezed
abstract class UserSearch with _$UserSearch {
  const factory UserSearch({
    required String username,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') String? lastName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _UserSearch;

  factory UserSearch.fromJson(Map<String, dynamic> json) =>
      _$UserSearchFromJson(json);
}
