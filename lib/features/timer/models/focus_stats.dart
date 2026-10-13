import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_stats.freezed.dart';
part 'focus_stats.g.dart';

@freezed
abstract class FocusStats with _$FocusStats {
  const factory FocusStats({
    @JsonKey(name: 'total_seconds') required int totalSeconds,
    @JsonKey(name: 'sessions_count') required int sessionsCount,
    @JsonKey(name: 'by_day') required List<FocusDayStat> byDay,
    @JsonKey(name: 'by_habit') required List<FocusHabitStat> byHabit,
  }) = _FocusStats;

  factory FocusStats.fromJson(Map<String, dynamic> json) =>
      _$FocusStatsFromJson(json);
}

@freezed
abstract class FocusDayStat with _$FocusDayStat {
  const factory FocusDayStat({
    required String date,
    required int seconds,
    required int sessions,
  }) = _FocusDayStat;

  factory FocusDayStat.fromJson(Map<String, dynamic> json) =>
      _$FocusDayStatFromJson(json);
}

@freezed
abstract class FocusHabitStat with _$FocusHabitStat {
  const factory FocusHabitStat({
    @JsonKey(name: 'template_id') String? templateId,
    required int seconds,
  }) = _FocusHabitStat;

  factory FocusHabitStat.fromJson(Map<String, dynamic> json) =>
      _$FocusHabitStatFromJson(json);
}
