import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_snapshot.freezed.dart';
part 'post_snapshot.g.dart';

@freezed
abstract class PostSnapshot with _$PostSnapshot {
  const factory PostSnapshot({
    @JsonKey(name: 'habit_id') String? habitId,
    @JsonKey(name: 'template_id') String? templateId,
    @JsonKey(name: 'habit_name') String? habitName,
    String? category,
    @JsonKey(name: 'logged_value') double? loggedValue,
    double? value,
    @JsonKey(name: 'target_value') double? targetValue,
    String? unit,
    @JsonKey(name: 'streak_days') int? streakDays,
    String? date,
    String? title,
    String? takeaway,
    @JsonKey(name: 'goal_id') String? goalId,
    @JsonKey(name: 'task_id') String? taskId,
    bool? completed,
  }) = _PostSnapshot;

  factory PostSnapshot.fromJson(Map<String, dynamic> json) =>
      _$PostSnapshotFromJson(json);
}
