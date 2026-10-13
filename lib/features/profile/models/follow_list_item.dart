import 'package:freezed_annotation/freezed_annotation.dart';

part 'follow_list_item.freezed.dart';
part 'follow_list_item.g.dart';

@freezed
abstract class FollowListItem with _$FollowListItem {
  const factory FollowListItem({
    required String username,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'you_follow') @Default(false) bool youFollow,
    @JsonKey(name: 'follows_you') @Default(false) bool followsYou,
  }) = _FollowListItem;

  factory FollowListItem.fromJson(Map<String, dynamic> json) =>
      _$FollowListItemFromJson(json);
}
