// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitDayStat _$HabitDayStatFromJson(Map<String, dynamic> json) =>
    _HabitDayStat(
      value: (json['value'] as num).toDouble(),
      status: $enumDecode(_$HabitLogStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$HabitDayStatToJson(_HabitDayStat instance) =>
    <String, dynamic>{
      'value': instance.value,
      'status': _$HabitLogStatusEnumMap[instance.status]!,
    };

const _$HabitLogStatusEnumMap = {
  HabitLogStatus.complete: 'COMPLETE',
  HabitLogStatus.incomplete: 'INCOMPLETE',
  HabitLogStatus.skipped: 'SKIPPED',
};

_HabitStats _$HabitStatsFromJson(Map<String, dynamic> json) => _HabitStats(
  habitId: json['habit_id'] as String,
  startDate: json['start_date'] as String,
  endDate: json['end_date'] as String,
  data: (json['data'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  days: (json['days'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, HabitDayStat.fromJson(e as Map<String, dynamic>)),
  ),
  totalCount: (json['total_count'] as num).toInt(),
  streak: (json['streak'] as num).toInt(),
  longestStreak: (json['longest_streak'] as num).toInt(),
  completionRate: (json['completion_rate'] as num).toDouble(),
  targetValue: (json['target_value'] as num).toDouble(),
  targetType: $enumDecode(_$TargetTypeEnumMap, json['target_type']),
  unitAbbreviation: json['unit_abbreviation'] as String?,
);

Map<String, dynamic> _$HabitStatsToJson(_HabitStats instance) =>
    <String, dynamic>{
      'habit_id': instance.habitId,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'data': instance.data,
      'days': instance.days,
      'total_count': instance.totalCount,
      'streak': instance.streak,
      'longest_streak': instance.longestStreak,
      'completion_rate': instance.completionRate,
      'target_value': instance.targetValue,
      'target_type': _$TargetTypeEnumMap[instance.targetType]!,
      'unit_abbreviation': instance.unitAbbreviation,
    };

const _$TargetTypeEnumMap = {
  TargetType.daily: 'DAILY',
  TargetType.weekly: 'WEEKLY',
  TargetType.monthly: 'MONTHLY',
};
