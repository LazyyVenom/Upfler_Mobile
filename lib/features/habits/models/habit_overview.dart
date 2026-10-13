import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'habit_overview.freezed.dart';
part 'habit_overview.g.dart';

@freezed
abstract class HabitOverview with _$HabitOverview {
  const factory HabitOverview({
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'end_date') required String endDate,
    required List<OverviewHabit> habits,
    @JsonKey(name: 'daily_summary')
    required List<OverviewDailySummary> dailySummary,
    required OverviewToday today,
  }) = _HabitOverview;

  factory HabitOverview.fromJson(Map<String, dynamic> json) =>
      _$HabitOverviewFromJson(json);
}

@freezed
abstract class OverviewHabit with _$OverviewHabit {
  const factory OverviewHabit({
    @JsonKey(name: 'template_id') required String templateId,
    required String name,
    @JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,
    @JsonKey(name: 'target_value') required double targetValue,
    @JsonKey(name: 'target_type') required TargetType targetType,
    required int streak,
    @JsonKey(name: 'longest_streak') required int longestStreak,
    required List<OverviewDay> days,
  }) = _OverviewHabit;

  factory OverviewHabit.fromJson(Map<String, dynamic> json) =>
      _$OverviewHabitFromJson(json);
}

@freezed
abstract class OverviewDay with _$OverviewDay {
  const factory OverviewDay({
    required String date,
    required double value,
    required HabitLogStatus status,
  }) = _OverviewDay;

  factory OverviewDay.fromJson(Map<String, dynamic> json) =>
      _$OverviewDayFromJson(json);
}

@freezed
abstract class OverviewDailySummary with _$OverviewDailySummary {
  const factory OverviewDailySummary({
    required String date,
    @JsonKey(name: 'completed_count') required int completedCount,
    @JsonKey(name: 'total_habits') required int totalHabits,
    required int percentage,
  }) = _OverviewDailySummary;

  factory OverviewDailySummary.fromJson(Map<String, dynamic> json) =>
      _$OverviewDailySummaryFromJson(json);
}

@freezed
abstract class OverviewToday with _$OverviewToday {
  const factory OverviewToday({
    required int completed,
    required int total,
    required double rate,
  }) = _OverviewToday;

  factory OverviewToday.fromJson(Map<String, dynamic> json) =>
      _$OverviewTodayFromJson(json);
}
