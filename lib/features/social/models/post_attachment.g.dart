// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_attachment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostAttachment _$PostAttachmentFromJson(
  Map<String, dynamic> json,
) => _PostAttachment(
  id: json['id'] as String,
  attachmentType: $enumDecode(_$AttachmentTypeEnumMap, json['attachment_type']),
  habitLogId: json['habit_log_id'] as String?,
  learningId: json['learning_id'] as String?,
  goalId: json['goal_id'] as String?,
  taskId: json['task_id'] as String?,
  snapshotData: json['snapshot_data'] == null
      ? null
      : PostSnapshot.fromJson(json['snapshot_data'] as Map<String, dynamic>),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$PostAttachmentToJson(_PostAttachment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'attachment_type': _$AttachmentTypeEnumMap[instance.attachmentType]!,
      'habit_log_id': instance.habitLogId,
      'learning_id': instance.learningId,
      'goal_id': instance.goalId,
      'task_id': instance.taskId,
      'snapshot_data': instance.snapshotData,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$AttachmentTypeEnumMap = {
  AttachmentType.habitLog: 'HABIT_LOG',
  AttachmentType.learning: 'LEARNING',
  AttachmentType.goal: 'GOAL',
  AttachmentType.task: 'TASK',
};
