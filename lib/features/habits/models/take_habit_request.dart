import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'take_habit_request.freezed.dart';
part 'take_habit_request.g.dart';

@freezed
abstract class TakeHabitRequest with _$TakeHabitRequest {
  const factory TakeHabitRequest({
    @JsonKey(name: 'template_id') required String templateId,
    @JsonKey(name: 'target_value') required double targetValue,
    @JsonKey(name: 'target_type')
    @Default(TargetType.daily)
    TargetType targetType,
    @JsonKey(name: 'publishing_type')
    @Default(PublishingType.public)
    PublishingType publishingType,
  }) = _TakeHabitRequest;

  factory TakeHabitRequest.fromJson(Map<String, dynamic> json) =>
      _$TakeHabitRequestFromJson(json);
}
