import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/session_celebration.dart';

part 'focus_timer_state.freezed.dart';
part 'focus_timer_state.g.dart';

@freezed
abstract class FocusTimerState with _$FocusTimerState {
  const factory FocusTimerState({
    @Default(FocusMode.focus) FocusMode mode,
    required int durationMinutes,
    required int timeLeftSeconds,
    @Default(false) bool isRunning,
    int? targetEndTime,
    int? pausedAt,
    @Default(0) int sessionsCompleted,
    DateTime? sessionStartedAt,
    String? clientSessionId,
    String? selectedHabitId,
    @Default(true) bool autoLogOnComplete,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SessionCelebration? lastCelebration,
    @JsonKey(includeFromJson: false, includeToJson: false) int? lastCompletedAt,
  }) = _FocusTimerState;

  factory FocusTimerState.fromJson(Map<String, dynamic> json) =>
      _$FocusTimerStateFromJson(json);
}
