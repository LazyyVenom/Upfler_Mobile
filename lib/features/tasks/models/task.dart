import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';

part 'task.freezed.dart';
part 'task.g.dart';

@freezed
abstract class Task with _$Task {
  const factory Task({
    required String id,
    required String title,
    @Default(false) bool completed,
    @JsonKey(name: 'publishing_type')
    @Default(PublishingType.private)
    PublishingType publishingType,
    @JsonKey(name: 'end_time') DateTime? endTime,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    RewardSummary? rewards,
  }) = _Task;

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}

@freezed
abstract class TaskCreate with _$TaskCreate {
  const factory TaskCreate({
    required String title,
    @Default(false) bool completed,
    @JsonKey(name: 'publishing_type')
    @Default(PublishingType.private)
    PublishingType publishingType,
    @JsonKey(name: 'end_time') DateTime? endTime,
  }) = _TaskCreate;

  factory TaskCreate.fromJson(Map<String, dynamic> json) =>
      _$TaskCreateFromJson(json);
}

@freezed
abstract class TaskUpdate with _$TaskUpdate {
  const TaskUpdate._();

  const factory TaskUpdate({
    String? title,
    bool? completed,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(name: 'end_time') DateTime? endTime,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearEndTime,
  }) = _TaskUpdate;

  factory TaskUpdate.fromJson(Map<String, dynamic> json) =>
      _$TaskUpdateFromJson(json);

  Map<String, dynamic> toPatchJson() {
    final json = toJson()..removeWhere((_, value) => value == null);
    if (clearEndTime) json['end_time'] = null;
    return json;
  }
}

@freezed
abstract class TaskStats with _$TaskStats {
  const factory TaskStats({
    @JsonKey(name: 'completed_total') required int completedTotal,
    @JsonKey(name: 'open_total') required int openTotal,
  }) = _TaskStats;

  factory TaskStats.fromJson(Map<String, dynamic> json) =>
      _$TaskStatsFromJson(json);
}
