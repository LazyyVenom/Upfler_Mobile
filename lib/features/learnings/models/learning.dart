import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';

part 'learning.freezed.dart';
part 'learning.g.dart';

@freezed
abstract class Learning with _$Learning {
  const factory Learning({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String title,
    String? takeaway,
    String? category,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    RewardSummary? rewards,
  }) = _Learning;

  factory Learning.fromJson(Map<String, dynamic> json) =>
      _$LearningFromJson(json);
}

@freezed
abstract class LearningCreate with _$LearningCreate {
  const factory LearningCreate({
    required String title,
    String? takeaway,
    String? category,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
  }) = _LearningCreate;

  factory LearningCreate.fromJson(Map<String, dynamic> json) =>
      _$LearningCreateFromJson(json);
}

@freezed
abstract class LearningUpdate with _$LearningUpdate {
  const LearningUpdate._();

  const factory LearningUpdate({
    String? title,
    String? takeaway,
    String? category,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearTakeaway,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearCategory,
  }) = _LearningUpdate;

  factory LearningUpdate.fromJson(Map<String, dynamic> json) =>
      _$LearningUpdateFromJson(json);

  Map<String, dynamic> toPatchJson() {
    final json = toJson()..removeWhere((_, value) => value == null);
    if (clearTakeaway) json['takeaway'] = null;
    if (clearCategory) json['category'] = null;
    return json;
  }
}
