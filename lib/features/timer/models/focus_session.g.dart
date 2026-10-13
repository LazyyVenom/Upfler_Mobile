// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FocusSessionCreate _$FocusSessionCreateFromJson(Map<String, dynamic> json) =>
    _FocusSessionCreate(
      kind: $enumDecode(_$FocusKindEnumMap, json['kind']),
      mode:
          $enumDecodeNullable(_$FocusModeEnumMap, json['mode']) ??
          FocusMode.focus,
      templateId: json['template_id'] as String?,
      plannedSeconds: (json['planned_seconds'] as num?)?.toInt(),
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      startedAt: DateTime.parse(json['started_at'] as String),
      endedAt: DateTime.parse(json['ended_at'] as String),
      completed: json['completed'] as bool? ?? true,
      logToHabit: json['log_to_habit'] as bool? ?? true,
      clientSessionId: json['client_session_id'] as String,
    );

Map<String, dynamic> _$FocusSessionCreateToJson(_FocusSessionCreate instance) =>
    <String, dynamic>{
      'kind': _$FocusKindEnumMap[instance.kind]!,
      'mode': _$FocusModeEnumMap[instance.mode]!,
      'template_id': instance.templateId,
      'planned_seconds': instance.plannedSeconds,
      'duration_seconds': instance.durationSeconds,
      'started_at': instance.startedAt.toIso8601String(),
      'ended_at': instance.endedAt.toIso8601String(),
      'completed': instance.completed,
      'log_to_habit': instance.logToHabit,
      'client_session_id': instance.clientSessionId,
    };

const _$FocusKindEnumMap = {
  FocusKind.timer: 'TIMER',
  FocusKind.stopwatch: 'STOPWATCH',
};

const _$FocusModeEnumMap = {
  FocusMode.focus: 'FOCUS',
  FocusMode.shortBreak: 'SHORT_BREAK',
  FocusMode.longBreak: 'LONG_BREAK',
};

_FocusSessionResponse _$FocusSessionResponseFromJson(
  Map<String, dynamic> json,
) => _FocusSessionResponse(
  id: json['id'] as String,
  kind: $enumDecode(_$FocusKindEnumMap, json['kind']),
  mode: $enumDecode(_$FocusModeEnumMap, json['mode']),
  templateId: json['template_id'] as String?,
  plannedSeconds: (json['planned_seconds'] as num?)?.toInt(),
  durationSeconds: (json['duration_seconds'] as num).toInt(),
  startedAt: DateTime.parse(json['started_at'] as String),
  endedAt: DateTime.parse(json['ended_at'] as String),
  completed: json['completed'] as bool,
  habitLogId: json['habit_log_id'] as String?,
  loggedValue: (json['logged_value'] as num?)?.toDouble(),
  clientSessionId: json['client_session_id'] as String,
  rewards: json['rewards'] == null
      ? null
      : RewardSummary.fromJson(json['rewards'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FocusSessionResponseToJson(
  _FocusSessionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': _$FocusKindEnumMap[instance.kind]!,
  'mode': _$FocusModeEnumMap[instance.mode]!,
  'template_id': instance.templateId,
  'planned_seconds': instance.plannedSeconds,
  'duration_seconds': instance.durationSeconds,
  'started_at': instance.startedAt.toIso8601String(),
  'ended_at': instance.endedAt.toIso8601String(),
  'completed': instance.completed,
  'habit_log_id': instance.habitLogId,
  'logged_value': instance.loggedValue,
  'client_session_id': instance.clientSessionId,
  'rewards': instance.rewards,
};
