// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostSnapshot _$PostSnapshotFromJson(Map<String, dynamic> json) =>
    _PostSnapshot(
      habitId: json['habit_id'] as String?,
      templateId: json['template_id'] as String?,
      habitName: json['habit_name'] as String?,
      category: json['category'] as String?,
      loggedValue: (json['logged_value'] as num?)?.toDouble(),
      value: (json['value'] as num?)?.toDouble(),
      targetValue: (json['target_value'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
      streakDays: (json['streak_days'] as num?)?.toInt(),
      date: json['date'] as String?,
      title: json['title'] as String?,
      takeaway: json['takeaway'] as String?,
      goalId: json['goal_id'] as String?,
      taskId: json['task_id'] as String?,
      completed: json['completed'] as bool?,
    );

Map<String, dynamic> _$PostSnapshotToJson(_PostSnapshot instance) =>
    <String, dynamic>{
      'habit_id': instance.habitId,
      'template_id': instance.templateId,
      'habit_name': instance.habitName,
      'category': instance.category,
      'logged_value': instance.loggedValue,
      'value': instance.value,
      'target_value': instance.targetValue,
      'unit': instance.unit,
      'streak_days': instance.streakDays,
      'date': instance.date,
      'title': instance.title,
      'takeaway': instance.takeaway,
      'goal_id': instance.goalId,
      'task_id': instance.taskId,
      'completed': instance.completed,
    };
