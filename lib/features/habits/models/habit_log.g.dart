// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitLogCreate _$HabitLogCreateFromJson(Map<String, dynamic> json) =>
    _HabitLogCreate(
      templateId: json['template_id'] as String,
      value: (json['value'] as num).toDouble(),
      date: json['date'] as String,
      logNote: json['log_note'] as String?,
      mode: $enumDecodeNullable(_$LogModeEnumMap, json['mode']) ?? LogMode.set,
      clientRequestId: json['client_request_id'] as String?,
    );

Map<String, dynamic> _$HabitLogCreateToJson(_HabitLogCreate instance) =>
    <String, dynamic>{
      'template_id': instance.templateId,
      'value': instance.value,
      'date': instance.date,
      'log_note': instance.logNote,
      'mode': _$LogModeEnumMap[instance.mode]!,
      'client_request_id': instance.clientRequestId,
    };

const _$LogModeEnumMap = {LogMode.set: 'SET', LogMode.increment: 'INCREMENT'};

_HabitLogResponse _$HabitLogResponseFromJson(Map<String, dynamic> json) =>
    _HabitLogResponse(
      id: json['id'] as String,
      templateId: json['template_id'] as String,
      value: (json['value'] as num).toDouble(),
      date: json['date'] as String,
      logNote: json['log_note'] as String?,
      status: $enumDecode(_$HabitLogStatusEnumMap, json['status']),
      loggedAt: json['logged_at'] == null
          ? null
          : DateTime.parse(json['logged_at'] as String),
      rewards: json['rewards'] == null
          ? null
          : RewardSummary.fromJson(json['rewards'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HabitLogResponseToJson(_HabitLogResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'template_id': instance.templateId,
      'value': instance.value,
      'date': instance.date,
      'log_note': instance.logNote,
      'status': _$HabitLogStatusEnumMap[instance.status]!,
      'logged_at': instance.loggedAt?.toIso8601String(),
      'rewards': instance.rewards,
    };

const _$HabitLogStatusEnumMap = {
  HabitLogStatus.complete: 'COMPLETE',
  HabitLogStatus.incomplete: 'INCOMPLETE',
  HabitLogStatus.skipped: 'SKIPPED',
};

_HabitLogListItem _$HabitLogListItemFromJson(Map<String, dynamic> json) =>
    _HabitLogListItem(
      id: json['id'] as String,
      templateId: json['template_id'] as String,
      date: json['date'] as String,
      value: (json['value'] as num).toDouble(),
      status: $enumDecode(_$HabitLogStatusEnumMap, json['status']),
      logNote: json['log_note'] as String?,
      loggedAt: json['logged_at'] == null
          ? null
          : DateTime.parse(json['logged_at'] as String),
    );

Map<String, dynamic> _$HabitLogListItemToJson(_HabitLogListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'template_id': instance.templateId,
      'date': instance.date,
      'value': instance.value,
      'status': _$HabitLogStatusEnumMap[instance.status]!,
      'log_note': instance.logNote,
      'logged_at': instance.loggedAt?.toIso8601String(),
    };
