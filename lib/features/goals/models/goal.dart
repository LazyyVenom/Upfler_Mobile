import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';

part 'goal.freezed.dart';
part 'goal.g.dart';

@freezed
abstract class Goal with _$Goal {
  const factory Goal({
    required String id,
    required String title,
    String? description,
    String? quote,
    @JsonKey(name: 'publishing_type') required PublishingType publishingType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _Goal;

  factory Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);
}

@freezed
abstract class GoalCreate with _$GoalCreate {
  const factory GoalCreate({
    required String title,
    String? description,
    String? quote,
    @JsonKey(name: 'publishing_type') required PublishingType publishingType,
  }) = _GoalCreate;

  factory GoalCreate.fromJson(Map<String, dynamic> json) =>
      _$GoalCreateFromJson(json);
}

@freezed
abstract class GoalUpdate with _$GoalUpdate {
  const GoalUpdate._();

  const factory GoalUpdate({
    String? title,
    String? description,
    String? quote,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearDescription,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearQuote,
  }) = _GoalUpdate;

  factory GoalUpdate.fromJson(Map<String, dynamic> json) =>
      _$GoalUpdateFromJson(json);

  Map<String, dynamic> toPatchJson() {
    final json = toJson()..removeWhere((_, value) => value == null);
    if (clearDescription) json['description'] = null;
    if (clearQuote) json['quote'] = null;
    return json;
  }
}
