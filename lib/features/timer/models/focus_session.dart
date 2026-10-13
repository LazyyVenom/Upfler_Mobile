import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';

part 'focus_session.freezed.dart';
part 'focus_session.g.dart';

enum FocusKind {
  @JsonValue('TIMER')
  timer,
  @JsonValue('STOPWATCH')
  stopwatch,
}

enum FocusMode {
  @JsonValue('FOCUS')
  focus,
  @JsonValue('SHORT_BREAK')
  shortBreak,
  @JsonValue('LONG_BREAK')
  longBreak,
}

@freezed
abstract class FocusSessionCreate with _$FocusSessionCreate {
  const factory FocusSessionCreate({
    required FocusKind kind,
    @Default(FocusMode.focus) FocusMode mode,
    @JsonKey(name: 'template_id') String? templateId,
    @JsonKey(name: 'planned_seconds') int? plannedSeconds,
    @JsonKey(name: 'duration_seconds') required int durationSeconds,
    @JsonKey(name: 'started_at') required DateTime startedAt,
    @JsonKey(name: 'ended_at') required DateTime endedAt,
    @Default(true) bool completed,
    @JsonKey(name: 'log_to_habit') @Default(true) bool logToHabit,
    @JsonKey(name: 'client_session_id') required String clientSessionId,
  }) = _FocusSessionCreate;

  factory FocusSessionCreate.fromJson(Map<String, dynamic> json) =>
      _$FocusSessionCreateFromJson(json);
}

@freezed
abstract class FocusSessionResponse with _$FocusSessionResponse {
  const factory FocusSessionResponse({
    required String id,
    required FocusKind kind,
    required FocusMode mode,
    @JsonKey(name: 'template_id') String? templateId,
    @JsonKey(name: 'planned_seconds') int? plannedSeconds,
    @JsonKey(name: 'duration_seconds') required int durationSeconds,
    @JsonKey(name: 'started_at') required DateTime startedAt,
    @JsonKey(name: 'ended_at') required DateTime endedAt,
    required bool completed,
    @JsonKey(name: 'habit_log_id') String? habitLogId,
    @JsonKey(name: 'logged_value') double? loggedValue,
    @JsonKey(name: 'client_session_id') required String clientSessionId,
    RewardSummary? rewards,
  }) = _FocusSessionResponse;

  factory FocusSessionResponse.fromJson(Map<String, dynamic> json) =>
      _$FocusSessionResponseFromJson(json);
}
