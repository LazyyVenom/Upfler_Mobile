import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'user_habit.freezed.dart';
part 'user_habit.g.dart';

@freezed
abstract class UserHabit with _$UserHabit {
  const factory UserHabit({
    @JsonKey(name: 'template_id') required String templateId,
    required String name,
    required double value,
    required int streak,
    @JsonKey(name: 'target_value') required double targetValue,
    @JsonKey(name: 'unit_name') String? unitName,
    @JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,
    @JsonKey(name: 'min_value') @Default(0) double minValue,
    @JsonKey(name: 'target_type')
    @Default(TargetType.daily)
    TargetType targetType,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
  }) = _UserHabit;

  factory UserHabit.fromJson(Map<String, dynamic> json) =>
      _$UserHabitFromJson(json);
}
