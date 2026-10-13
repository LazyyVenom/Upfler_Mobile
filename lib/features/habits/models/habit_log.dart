import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'habit_log.freezed.dart';
part 'habit_log.g.dart';

@freezed
abstract class HabitLogCreate with _$HabitLogCreate {
  const factory HabitLogCreate({
    @JsonKey(name: 'template_id') required String templateId,
    required double value,
    required String date,
    @JsonKey(name: 'log_note') String? logNote,
    @Default(LogMode.set) LogMode mode,
    @JsonKey(name: 'client_request_id') String? clientRequestId,
  }) = _HabitLogCreate;

  factory HabitLogCreate.fromJson(Map<String, dynamic> json) =>
      _$HabitLogCreateFromJson(json);
}

@freezed
abstract class HabitLogResponse with _$HabitLogResponse {
  const factory HabitLogResponse({
    required String id,
    @JsonKey(name: 'template_id') required String templateId,
    required double value,
    required String date,
    @JsonKey(name: 'log_note') String? logNote,
    required HabitLogStatus status,
    @JsonKey(name: 'logged_at') DateTime? loggedAt,
    RewardSummary? rewards,
  }) = _HabitLogResponse;

  factory HabitLogResponse.fromJson(Map<String, dynamic> json) =>
      _$HabitLogResponseFromJson(json);
}

@freezed
abstract class HabitLogListItem with _$HabitLogListItem {
  const factory HabitLogListItem({
    required String id,
    @JsonKey(name: 'template_id') required String templateId,
    required String date,
    required double value,
    required HabitLogStatus status,
    @JsonKey(name: 'log_note') String? logNote,
    @JsonKey(name: 'logged_at') DateTime? loggedAt,
  }) = _HabitLogListItem;

  factory HabitLogListItem.fromJson(Map<String, dynamic> json) =>
      _$HabitLogListItemFromJson(json);
}
