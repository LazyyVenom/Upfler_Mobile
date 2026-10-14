import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';

part 'goals_state.freezed.dart';

@freezed
abstract class GoalsState with _$GoalsState {
  const factory GoalsState({
    @Default(<Goal>[]) List<Goal> goals,
    @Default(false) bool loading,
    String? error,
  }) = _GoalsState;
}
