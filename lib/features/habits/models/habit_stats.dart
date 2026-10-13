import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'habit_stats.freezed.dart';
part 'habit_stats.g.dart';

@freezed
abstract class HabitDayStat with _$HabitDayStat {
  const factory HabitDayStat({
    required double value,
    required HabitLogStatus status,
  }) = _HabitDayStat;

  factory HabitDayStat.fromJson(Map<String, dynamic> json) =>
      _$HabitDayStatFromJson(json);
}

@freezed
abstract class HabitStats with _$HabitStats {
  const factory HabitStats({
    @JsonKey(name: 'habit_id') required String habitId,
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'end_date') required String endDate,
    required Map<String, double> data,
    required Map<String, HabitDayStat> days,
    @JsonKey(name: 'total_count') required int totalCount,
    required int streak,
    @JsonKey(name: 'longest_streak') required int longestStreak,
    @JsonKey(name: 'completion_rate') required double completionRate,
    @JsonKey(name: 'target_value') required double targetValue,
    @JsonKey(name: 'target_type') required TargetType targetType,
    @JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,
  }) = _HabitStats;

  factory HabitStats.fromJson(Map<String, dynamic> json) =>
      _$HabitStatsFromJson(json);
}
