// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatePostRequest _$CreatePostRequestFromJson(Map<String, dynamic> json) =>
    _CreatePostRequest(
      title: json['title'] as String?,
      content: json['content'] as String,
      publishingType:
          $enumDecodeNullable(
            _$PublishingTypeEnumMap,
            json['publishing_type'],
          ) ??
          PublishingType.public,
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map(
                (e) =>
                    CreateAttachmentRequest.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$CreatePostRequestToJson(_CreatePostRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
      'publishing_type': _$PublishingTypeEnumMap[instance.publishingType]!,
      'attachments': instance.attachments,
    };

const _$PublishingTypeEnumMap = {
  PublishingType.private: 'PRIVATE',
  PublishingType.public: 'PUBLIC',
  PublishingType.friends: 'FRIENDS',
};

_CreateAttachmentRequest _$CreateAttachmentRequestFromJson(
  Map<String, dynamic> json,
) => _CreateAttachmentRequest(
  attachmentType: $enumDecode(_$AttachmentTypeEnumMap, json['attachment_type']),
  habitLogId: json['habit_log_id'] as String?,
  learningId: json['learning_id'] as String?,
  goalId: json['goal_id'] as String?,
  taskId: json['task_id'] as String?,
  newLearning: json['new_learning'] == null
      ? null
      : NewLearningRequest.fromJson(
          json['new_learning'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$CreateAttachmentRequestToJson(
  _CreateAttachmentRequest instance,
) => <String, dynamic>{
  'attachment_type': _$AttachmentTypeEnumMap[instance.attachmentType]!,
  'habit_log_id': instance.habitLogId,
  'learning_id': instance.learningId,
  'goal_id': instance.goalId,
  'task_id': instance.taskId,
  'new_learning': instance.newLearning,
};

const _$AttachmentTypeEnumMap = {
  AttachmentType.habitLog: 'HABIT_LOG',
  AttachmentType.learning: 'LEARNING',
  AttachmentType.goal: 'GOAL',
  AttachmentType.task: 'TASK',
};

_NewLearningRequest _$NewLearningRequestFromJson(Map<String, dynamic> json) =>
    _NewLearningRequest(
      title: json['title'] as String,
      takeaway: json['takeaway'] as String?,
      category: json['category'] as String?,
    );

Map<String, dynamic> _$NewLearningRequestToJson(_NewLearningRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'takeaway': instance.takeaway,
      'category': instance.category,
    };
