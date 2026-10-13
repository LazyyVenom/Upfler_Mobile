import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_author.freezed.dart';
part 'post_author.g.dart';

@freezed
abstract class PostAuthor with _$PostAuthor {
  const factory PostAuthor({
    required String username,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @Default(1) int level,
    @JsonKey(name: 'tier_name') @Default('Stray') String tierName,
  }) = _PostAuthor;

  factory PostAuthor.fromJson(Map<String, dynamic> json) =>
      _$PostAuthorFromJson(json);
}
