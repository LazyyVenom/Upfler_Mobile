import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/post_comment.dart';

part 'comment_page.freezed.dart';
part 'comment_page.g.dart';

@freezed
abstract class CommentPage with _$CommentPage {
  const factory CommentPage({
    required List<PostComment> items,
    required int total,
  }) = _CommentPage;

  factory CommentPage.fromJson(Map<String, dynamic> json) =>
      _$CommentPageFromJson(json);
}
