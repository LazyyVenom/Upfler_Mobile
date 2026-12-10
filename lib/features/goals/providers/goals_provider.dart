import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/freshness.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/goals/data/goals_repository.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/goals/providers/goals_state.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

class GoalsController extends Notifier<GoalsState> {
  Object _token = Object();
  int _fetchSeq = 0;
  int _mutationSeq = 0;
  DateTime? _fetchedAt;

  @override
  GoalsState build() {
    ref.watch(currentUsernameProvider);
    _token = Object();
    _fetchedAt = null;
    ref.onDispose(() {
      _token = Object();
    });
    return const GoalsState();
  }

  GoalsRepository get _repo => ref.read(goalsRepositoryProvider);

  bool _alive(Object token) => identical(token, _token);

  DateTime _now() => ref.read(clockProvider)();

  Future<void> refreshIfStale() async {
    if (state.loading || !isStale(_fetchedAt, _now())) return;
    await fetch();
  }

  Future<void> fetch() async {
    final token = _token;
    final seq = ++_fetchSeq;
    final startMutation = _mutationSeq;
    state = state.copyWith(loading: true, error: null);
    try {
      final goals = await _repo.fetchMine();
      if (!_alive(token) || seq != _fetchSeq) return;
      if (startMutation != _mutationSeq) {
        unawaited(fetch());
        return;
      }
      _fetchedAt = _now();
      state = state.copyWith(goals: goals, loading: false);
    } catch (error) {
      if (!_alive(token) || seq != _fetchSeq) return;
      state = state.copyWith(
        loading: false,
        error: isCancelled(error) ? null : error,
      );
    }
  }

  Future<Goal> create(GoalCreate body) async {
    final token = _token;
    final goal = await _repo.create(body);
    ref.track(AnalyticsEvents.goalCreated);
    if (!_alive(token)) return goal;
    _mutationSeq++;
    state = state.copyWith(goals: [...state.goals, goal]);
    return goal;
  }

  Future<Goal> update(String goalId, GoalUpdate body) async {
    final token = _token;
    final goal = await _repo.update(goalId, body);
    if (!_alive(token)) return goal;
    _mutationSeq++;
    state = state.copyWith(
      goals: [for (final g in state.goals) g.id == goal.id ? goal : g],
    );
    return goal;
  }

  Future<void> delete(String goalId) async {
    final token = _token;
    await _repo.delete(goalId);
    if (!_alive(token)) return;
    _mutationSeq++;
    state = state.copyWith(
      goals: state.goals.where((g) => g.id != goalId).toList(),
    );
  }
}

final goalsProvider = NotifierProvider<GoalsController, GoalsState>(
  GoalsController.new,
);
