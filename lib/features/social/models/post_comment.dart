import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/post_author.dart';

part 'post_comment.freezed.dart';
part 'post_comment.g.dart';

@freezed
abstract class PostComment with _$PostComment {
  const factory PostComment({
    required String id,
    @JsonKey(name: 'post_id') required String postId,
    required String content,
    @Default([]) List<String> mentions,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    required PostAuthor author,
    @JsonKey(name: 'can_delete') @Default(false) bool canDelete,
  }) = _PostComment;

  factory PostComment.fromJson(Map<String, dynamic> json) =>
      _$PostCommentFromJson(json);
}
