import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';

part 'feed_page.freezed.dart';
part 'feed_page.g.dart';

@freezed
abstract class FeedPage with _$FeedPage {
  const factory FeedPage({required List<FeedPost> items, required int total}) =
      _FeedPage;

  factory FeedPage.fromJson(Map<String, dynamic> json) =>
      _$FeedPageFromJson(json);
}
