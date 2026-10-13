import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/publishing_type.dart';

part 'create_post_request.freezed.dart';
part 'create_post_request.g.dart';

@freezed
abstract class CreatePostRequest with _$CreatePostRequest {
  const factory CreatePostRequest({
    String? title,
    required String content,
    @JsonKey(name: 'publishing_type')
    @Default(PublishingType.public)
    PublishingType publishingType,
    @Default([]) List<CreateAttachmentRequest> attachments,
  }) = _CreatePostRequest;

  factory CreatePostRequest.fromJson(Map<String, dynamic> json) =>
      _$CreatePostRequestFromJson(json);
}

@freezed
abstract class CreateAttachmentRequest with _$CreateAttachmentRequest {
  const factory CreateAttachmentRequest({
    @JsonKey(name: 'attachment_type') required AttachmentType attachmentType,
    @JsonKey(name: 'habit_log_id') String? habitLogId,
    @JsonKey(name: 'learning_id') String? learningId,
    @JsonKey(name: 'goal_id') String? goalId,
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'new_learning') NewLearningRequest? newLearning,
  }) = _CreateAttachmentRequest;

  factory CreateAttachmentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateAttachmentRequestFromJson(json);
}

@freezed
abstract class NewLearningRequest with _$NewLearningRequest {
  const factory NewLearningRequest({
    required String title,
    required String takeaway,
    String? category,
  }) = _NewLearningRequest;

  factory NewLearningRequest.fromJson(Map<String, dynamic> json) =>
      _$NewLearningRequestFromJson(json);
}
