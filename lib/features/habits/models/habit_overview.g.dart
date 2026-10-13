// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitOverview _$HabitOverviewFromJson(Map<String, dynamic> json) =>
    _HabitOverview(
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      habits: (json['habits'] as List<dynamic>)
          .map((e) => OverviewHabit.fromJson(e as Map<String, dynamic>))
          .toList(),
      dailySummary: (json['daily_summary'] as List<dynamic>)
          .map((e) => OverviewDailySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      today: OverviewToday.fromJson(json['today'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HabitOverviewToJson(_HabitOverview instance) =>
    <String, dynamic>{
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'habits': instance.habits,
      'daily_summary': instance.dailySummary,
      'today': instance.today,
    };

_OverviewHabit _$OverviewHabitFromJson(Map<String, dynamic> json) =>
    _OverviewHabit(
      templateId: json['template_id'] as String,
      name: json['name'] as String,
      unitAbbreviation: json['unit_abbreviation'] as String?,
      targetValue: (json['target_value'] as num).toDouble(),
      targetType: $enumDecode(_$TargetTypeEnumMap, json['target_type']),
      streak: (json['streak'] as num).toInt(),
      longestStreak: (json['longest_streak'] as num).toInt(),
      days: (json['days'] as List<dynamic>)
          .map((e) => OverviewDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OverviewHabitToJson(_OverviewHabit instance) =>
    <String, dynamic>{
      'template_id': instance.templateId,
      'name': instance.name,
      'unit_abbreviation': instance.unitAbbreviation,
      'target_value': instance.targetValue,
      'target_type': _$TargetTypeEnumMap[instance.targetType]!,
      'streak': instance.streak,
      'longest_streak': instance.longestStreak,
      'days': instance.days,
    };

const _$TargetTypeEnumMap = {
  TargetType.daily: 'DAILY',
  TargetType.weekly: 'WEEKLY',
  TargetType.monthly: 'MONTHLY',
};

_OverviewDay _$OverviewDayFromJson(Map<String, dynamic> json) => _OverviewDay(
  date: json['date'] as String,
  value: (json['value'] as num).toDouble(),
  status: $enumDecode(_$HabitLogStatusEnumMap, json['status']),
);

Map<String, dynamic> _$OverviewDayToJson(_OverviewDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'value': instance.value,
      'status': _$HabitLogStatusEnumMap[instance.status]!,
    };

const _$HabitLogStatusEnumMap = {
  HabitLogStatus.complete: 'COMPLETE',
  HabitLogStatus.incomplete: 'INCOMPLETE',
  HabitLogStatus.skipped: 'SKIPPED',
};

_OverviewDailySummary _$OverviewDailySummaryFromJson(
  Map<String, dynamic> json,
) => _OverviewDailySummary(
  date: json['date'] as String,
  completedCount: (json['completed_count'] as num).toInt(),
  totalHabits: (json['total_habits'] as num).toInt(),
  percentage: (json['percentage'] as num).toInt(),
);

Map<String, dynamic> _$OverviewDailySummaryToJson(
  _OverviewDailySummary instance,
) => <String, dynamic>{
  'date': instance.date,
  'completed_count': instance.completedCount,
  'total_habits': instance.totalHabits,
  'percentage': instance.percentage,
};

_OverviewToday _$OverviewTodayFromJson(Map<String, dynamic> json) =>
    _OverviewToday(
      completed: (json['completed'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      rate: (json['rate'] as num).toDouble(),
    );

Map<String, dynamic> _$OverviewTodayToJson(_OverviewToday instance) =>
    <String, dynamic>{
      'completed': instance.completed,
      'total': instance.total,
      'rate': instance.rate,
    };
