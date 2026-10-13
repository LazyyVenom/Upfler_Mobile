import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmark_author.freezed.dart';
part 'bookmark_author.g.dart';

@freezed
abstract class BookmarkAuthor with _$BookmarkAuthor {
  const factory BookmarkAuthor({
    required String username,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _BookmarkAuthor;

  factory BookmarkAuthor.fromJson(Map<String, dynamic> json) =>
      _$BookmarkAuthorFromJson(json);
}
