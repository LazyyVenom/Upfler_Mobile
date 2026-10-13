import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/post_snapshot.dart';

part 'post_attachment.freezed.dart';
part 'post_attachment.g.dart';

@freezed
abstract class PostAttachment with _$PostAttachment {
  const factory PostAttachment({
    required String id,
    @JsonKey(name: 'attachment_type') required AttachmentType attachmentType,
    @JsonKey(name: 'habit_log_id') String? habitLogId,
    @JsonKey(name: 'learning_id') String? learningId,
    @JsonKey(name: 'goal_id') String? goalId,
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'snapshot_data') PostSnapshot? snapshotData,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PostAttachment;

  factory PostAttachment.fromJson(Map<String, dynamic> json) =>
      _$PostAttachmentFromJson(json);
}
