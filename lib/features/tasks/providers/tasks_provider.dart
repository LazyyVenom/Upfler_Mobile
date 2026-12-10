import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/core/session/freshness.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/data/tasks_repository.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_state.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

int? _adjustTotal(int? total, int delta) {
  return total == null ? null : math.max(0, total + delta);
}

class TasksController extends Notifier<TasksState> {
  Object _token = Object();
  int _fetchSeq = 0;
  int _totalSeq = 0;
  final Map<String, int> _toggleSeq = {};
  DateTime? _fetchedAt;
  DateTime? _statsFetchedAt;
  bool _statsInFlight = false;

  @override
  TasksState build() {
    ref.watch(currentUsernameProvider);
    _token = Object();
    _fetchedAt = null;
    _statsFetchedAt = null;
    _statsInFlight = false;
    ref.onDispose(() {
      _token = Object();
    });
    return const TasksState();
  }

  TasksRepository get _repo => ref.read(tasksRepositoryProvider);

  bool _alive(Object token) => identical(token, _token);

  DateTime _now() => ref.read(clockProvider)();

  Future<void> refreshIfStale() => Future.wait([
    if (!state.loading && isStale(_fetchedAt, _now())) fetch(),
    if (!_statsInFlight && isStale(_statsFetchedAt, _now())) fetchStats(),
  ]);

  Future<void> fetch() async {
    final token = _token;
    final seq = ++_fetchSeq;
    state = state.copyWith(loading: true, error: null);
    try {
      final tasks = await _repo.fetchMine();
      if (!_alive(token) || seq != _fetchSeq) return;
      _fetchedAt = _now();
      state = state.copyWith(tasks: tasks, loading: false);
    } catch (error) {
      if (!_alive(token) || seq != _fetchSeq) return;
      state = state.copyWith(
        loading: false,
        error: isCancelled(error) ? null : error,
      );
    }
  }

  Future<void> fetchStats() async {
    final token = _token;
    final seq = ++_totalSeq;
    _statsInFlight = true;
    try {
      final stats = await _repo.fetchStats();
      if (!_alive(token) || seq != _totalSeq) return;
      _statsFetchedAt = _now();
      state = state.copyWith(
        completedTotal: stats.completedTotal,
        openTotal: stats.openTotal,
      );
    } catch (error) {
      if (!_alive(token) || seq != _totalSeq) return;
      state = state.copyWith(error: isCancelled(error) ? null : error);
    } finally {
      if (seq == _totalSeq) _statsInFlight = false;
    }
  }

  Future<void> create(TaskCreate body) async {
    final token = _token;
    final task = await _repo.create(body);
    ref.track(AnalyticsEvents.taskCreated, {
      AnalyticsProps.hasDueDate: body.endTime != null,
    });
    if (!_alive(token)) return;
    state = state.copyWith(
      tasks: [...state.tasks, task],
      completedTotal: _adjustTotal(
        state.completedTotal,
        task.completed ? 1 : 0,
      ),
      openTotal: _adjustTotal(state.openTotal, task.completed ? 0 : 1),
    );
  }

  Future<RewardSummary?> complete(String taskId) => _setCompleted(taskId, true);

  Future<RewardSummary?> uncomplete(String taskId) =>
      _setCompleted(taskId, false);

  Future<RewardSummary?> _setCompleted(String taskId, bool completed) async {
    final token = _token;
    final seq = (_toggleSeq[taskId] ?? 0) + 1;
    _toggleSeq[taskId] = seq;
    bool isLatest() => _alive(token) && _toggleSeq[taskId] == seq;

    final current = _find(taskId);
    final delta = current != null && current.completed != completed
        ? (completed ? 1 : -1)
        : 0;

    state = state.copyWith(
      tasks: [
        for (final t in state.tasks)
          t.id == taskId ? t.copyWith(completed: completed) : t,
      ],
      completedTotal: _adjustTotal(state.completedTotal, delta),
      openTotal: _adjustTotal(state.openTotal, -delta),
      error: null,
    );

    try {
      final updated = await _repo.update(
        taskId,
        TaskUpdate(completed: completed),
      );
      if (completed) {
        ref.track(AnalyticsEvents.taskCompleted, {
          AnalyticsProps.taskId: taskId,
        });
      }
      if (!isLatest()) return null;
      state = state.copyWith(
        tasks: [for (final t in state.tasks) t.id == updated.id ? updated : t],
      );
      unawaited(fetchStats());
      return updated.rewards;
    } catch (error) {
      if (!isLatest()) return null;
      state = state.copyWith(
        tasks: [
          for (final t in state.tasks)
            t.id == taskId ? t.copyWith(completed: !completed) : t,
        ],
        completedTotal: _adjustTotal(state.completedTotal, -delta),
        openTotal: _adjustTotal(state.openTotal, delta),
      );
      rethrow;
    }
  }

  Future<void> delete(String taskId) async {
    final token = _token;
    final index = state.tasks.indexWhere((t) => t.id == taskId);
    final removed = index >= 0 ? state.tasks[index] : null;
    final completedDelta = (removed?.completed ?? false) ? -1 : 0;
    final openDelta = removed != null && !removed.completed ? -1 : 0;
    state = state.copyWith(
      tasks: state.tasks.where((t) => t.id != taskId).toList(),
      completedTotal: _adjustTotal(state.completedTotal, completedDelta),
      openTotal: _adjustTotal(state.openTotal, openDelta),
      error: null,
    );
    try {
      await _repo.delete(taskId);
    } catch (_) {
      if (_alive(token) && removed != null) {
        final tasks = [...state.tasks];
        if (!tasks.any((t) => t.id == taskId)) {
          tasks.insert(index.clamp(0, tasks.length), removed);
        }
        state = state.copyWith(
          tasks: tasks,
          completedTotal: _adjustTotal(state.completedTotal, -completedDelta),
          openTotal: _adjustTotal(state.openTotal, -openDelta),
        );
      }
      rethrow;
    }
  }

  Future<void> update(String taskId, TaskUpdate body) async {
    final token = _token;
    final updated = await _repo.update(taskId, body);
    if (!_alive(token)) return;
    final prev = _find(updated.id);
    final delta = prev == null
        ? 0
        : (updated.completed ? 1 : 0) - (prev.completed ? 1 : 0);
    state = state.copyWith(
      tasks: [for (final t in state.tasks) t.id == updated.id ? updated : t],
      completedTotal: _adjustTotal(state.completedTotal, delta),
      openTotal: _adjustTotal(state.openTotal, -delta),
    );
  }

  Task? _find(String taskId) {
    for (final task in state.tasks) {
      if (task.id == taskId) return task;
    }
    return null;
  }
}

final tasksProvider = NotifierProvider<TasksController, TasksState>(
  TasksController.new,
);
