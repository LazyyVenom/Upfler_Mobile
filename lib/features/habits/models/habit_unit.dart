import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_unit.freezed.dart';
part 'habit_unit.g.dart';

@freezed
abstract class HabitUnit with _$HabitUnit {
  const factory HabitUnit({
    required String id,
    required String name,
    String? abbreviation,
    @JsonKey(name: 'min_value') required double minValue,
    @JsonKey(name: 'max_value') required double maxValue,
    @JsonKey(name: 'step_size') double? stepSize,
  }) = _HabitUnit;

  factory HabitUnit.fromJson(Map<String, dynamic> json) =>
      _$HabitUnitFromJson(json);
}
