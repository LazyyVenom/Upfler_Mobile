// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_timer_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FocusTimerState _$FocusTimerStateFromJson(Map<String, dynamic> json) =>
    _FocusTimerState(
      mode:
          $enumDecodeNullable(_$FocusModeEnumMap, json['mode']) ??
          FocusMode.focus,
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      timeLeftSeconds: (json['timeLeftSeconds'] as num).toInt(),
      isRunning: json['isRunning'] as bool? ?? false,
      targetEndTime: (json['targetEndTime'] as num?)?.toInt(),
      pausedAt: (json['pausedAt'] as num?)?.toInt(),
      sessionsCompleted: (json['sessionsCompleted'] as num?)?.toInt() ?? 0,
      sessionStartedAt: json['sessionStartedAt'] == null
          ? null
          : DateTime.parse(json['sessionStartedAt'] as String),
      clientSessionId: json['clientSessionId'] as String?,
      selectedHabitId: json['selectedHabitId'] as String?,
      autoLogOnComplete: json['autoLogOnComplete'] as bool? ?? true,
    );

Map<String, dynamic> _$FocusTimerStateToJson(_FocusTimerState instance) =>
    <String, dynamic>{
      'mode': _$FocusModeEnumMap[instance.mode]!,
      'durationMinutes': instance.durationMinutes,
      'timeLeftSeconds': instance.timeLeftSeconds,
      'isRunning': instance.isRunning,
      'targetEndTime': instance.targetEndTime,
      'pausedAt': instance.pausedAt,
      'sessionsCompleted': instance.sessionsCompleted,
      'sessionStartedAt': instance.sessionStartedAt?.toIso8601String(),
      'clientSessionId': instance.clientSessionId,
      'selectedHabitId': instance.selectedHabitId,
      'autoLogOnComplete': instance.autoLogOnComplete,
    };

const _$FocusModeEnumMap = {
  FocusMode.focus: 'FOCUS',
  FocusMode.shortBreak: 'SHORT_BREAK',
  FocusMode.longBreak: 'LONG_BREAK',
};
