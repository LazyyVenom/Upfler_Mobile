import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/social/models/post_author.dart';

part 'learning_detail.freezed.dart';
part 'learning_detail.g.dart';

@freezed
abstract class LearningDetail with _$LearningDetail {
  const LearningDetail._();

  const factory LearningDetail({
    required String id,
    required String title,
    required String takeaway,
    String? category,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    required PostAuthor author,
    @JsonKey(name: 'is_owner') @Default(false) bool isOwner,
  }) = _LearningDetail;

  factory LearningDetail.fromJson(Map<String, dynamic> json) =>
      _$LearningDetailFromJson(json);

  Learning toLearning() => Learning(
    id: id,
    userId: '',
    title: title,
    takeaway: takeaway,
    category: category,
    publishingType: publishingType,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
