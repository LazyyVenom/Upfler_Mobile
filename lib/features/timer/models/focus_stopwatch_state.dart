import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/timer/models/session_celebration.dart';

part 'focus_stopwatch_state.freezed.dart';
part 'focus_stopwatch_state.g.dart';

@freezed
abstract class FocusStopwatchState with _$FocusStopwatchState {
  const factory FocusStopwatchState({
    @Default(0) int elapsedMs,
    @Default(false) bool isRunning,
    int? startTime,
    int? pausedAt,
    String? selectedHabitId,
    String? clientSessionId,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(0)
    int elapsedSeconds,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SessionCelebration? lastCelebration,
  }) = _FocusStopwatchState;

  factory FocusStopwatchState.fromJson(Map<String, dynamic> json) =>
      _$FocusStopwatchStateFromJson(json);
}
