import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/post_attachment.dart';
import 'package:upfler_mobile/features/social/models/post_author.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/social/models/reactions_summary.dart';
import 'package:upfler_mobile/features/social/models/user_reactions.dart';

part 'feed_post.freezed.dart';
part 'feed_post.g.dart';

@freezed
abstract class FeedPost with _$FeedPost {
  const factory FeedPost({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    String? title,
    required String content,
    @JsonKey(name: 'publishing_type') required PublishingType publishingType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @Default([]) List<PostAttachment> attachments,
    required PostAuthor author,
    @Default(ReactionsSummary()) ReactionsSummary reactions,
    @JsonKey(name: 'user_reactions')
    @Default(UserReactions())
    UserReactions userReactions,
    @JsonKey(name: 'is_bookmarked') @Default(false) bool isBookmarked,
    @JsonKey(name: 'comments_count') @Default(0) int commentsCount,
    @Default([]) List<String> mentions,
  }) = _FeedPost;

  factory FeedPost.fromJson(Map<String, dynamic> json) =>
      _$FeedPostFromJson(json);
}
