import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_goal.freezed.dart';
part 'profile_goal.g.dart';

@freezed
abstract class ProfileGoal with _$ProfileGoal {
  const factory ProfileGoal({required String id, required String title}) =
      _ProfileGoal;

  factory ProfileGoal.fromJson(Map<String, dynamic> json) =>
      _$ProfileGoalFromJson(json);
}
