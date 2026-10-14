import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';
import 'package:upfler_mobile/features/notifications/models/notification_actor.dart';

part 'bookmark_item.freezed.dart';
part 'bookmark_item.g.dart';

@freezed
abstract class BookmarkItem with _$BookmarkItem {
  const factory BookmarkItem({
    required String id,
    @JsonKey(name: 'target_type') required BookmarkTarget targetType,
    @JsonKey(name: 'target_id') required String targetId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    String? title,
    String? content,
    NotificationActor? author,
    @JsonKey(name: 'category_name') String? categoryName,
  }) = _BookmarkItem;

  factory BookmarkItem.fromJson(Map<String, dynamic> json) =>
      _$BookmarkItemFromJson(json);
}
