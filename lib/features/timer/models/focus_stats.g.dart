// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FocusStats _$FocusStatsFromJson(Map<String, dynamic> json) => _FocusStats(
  totalSeconds: (json['total_seconds'] as num).toInt(),
  sessionsCount: (json['sessions_count'] as num).toInt(),
  byDay: (json['by_day'] as List<dynamic>)
      .map((e) => FocusDayStat.fromJson(e as Map<String, dynamic>))
      .toList(),
  byHabit: (json['by_habit'] as List<dynamic>)
      .map((e) => FocusHabitStat.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FocusStatsToJson(_FocusStats instance) =>
    <String, dynamic>{
      'total_seconds': instance.totalSeconds,
      'sessions_count': instance.sessionsCount,
      'by_day': instance.byDay,
      'by_habit': instance.byHabit,
    };

_FocusDayStat _$FocusDayStatFromJson(Map<String, dynamic> json) =>
    _FocusDayStat(
      date: json['date'] as String,
      seconds: (json['seconds'] as num).toInt(),
      sessions: (json['sessions'] as num).toInt(),
    );

Map<String, dynamic> _$FocusDayStatToJson(_FocusDayStat instance) =>
    <String, dynamic>{
      'date': instance.date,
      'seconds': instance.seconds,
      'sessions': instance.sessions,
    };

_FocusHabitStat _$FocusHabitStatFromJson(Map<String, dynamic> json) =>
    _FocusHabitStat(
      templateId: json['template_id'] as String?,
      seconds: (json['seconds'] as num).toInt(),
    );

Map<String, dynamic> _$FocusHabitStatToJson(_FocusHabitStat instance) =>
    <String, dynamic>{
      'template_id': instance.templateId,
      'seconds': instance.seconds,
    };
