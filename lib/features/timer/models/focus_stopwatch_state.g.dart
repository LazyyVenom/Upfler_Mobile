// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_stopwatch_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FocusStopwatchState _$FocusStopwatchStateFromJson(Map<String, dynamic> json) =>
    _FocusStopwatchState(
      elapsedMs: (json['elapsedMs'] as num?)?.toInt() ?? 0,
      isRunning: json['isRunning'] as bool? ?? false,
      startTime: (json['startTime'] as num?)?.toInt(),
      pausedAt: (json['pausedAt'] as num?)?.toInt(),
      selectedHabitId: json['selectedHabitId'] as String?,
      clientSessionId: json['clientSessionId'] as String?,
    );

Map<String, dynamic> _$FocusStopwatchStateToJson(
  _FocusStopwatchState instance,
) => <String, dynamic>{
  'elapsedMs': instance.elapsedMs,
  'isRunning': instance.isRunning,
  'startTime': instance.startTime,
  'pausedAt': instance.pausedAt,
  'selectedHabitId': instance.selectedHabitId,
  'clientSessionId': instance.clientSessionId,
};
