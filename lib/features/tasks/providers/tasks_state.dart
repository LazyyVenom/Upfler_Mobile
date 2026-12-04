import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';

part 'tasks_state.freezed.dart';

@freezed
abstract class TasksState with _$TasksState {
  const factory TasksState({
    @Default(<Task>[]) List<Task> tasks,
    int? completedTotal,
    int? openTotal,
    @Default(false) bool loading,
    Object? error,
  }) = _TasksState;
}
