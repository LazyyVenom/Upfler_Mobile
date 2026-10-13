import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/learnings/data/learnings_repository.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';

class LearningsController extends AsyncNotifier<List<Learning>> {
  @override
  Future<List<Learning>> build() async {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) return const [];
    return ref.read(learningsRepositoryProvider).fetchMine();
  }

  Future<Learning> add(LearningCreate body) async {
    final created = await ref.read(learningsRepositoryProvider).create(body);
    final current = state.value ?? const <Learning>[];
    state = AsyncData([created, ...current]);
    return created;
  }

  Future<Learning> edit(String id, LearningUpdate body) async {
    final updated = await ref
        .read(learningsRepositoryProvider)
        .update(id, body);
    final current = state.value ?? const <Learning>[];
    state = AsyncData([
      for (final item in current)
        if (item.id == id) updated else item,
    ]);
    return updated;
  }

  Future<void> remove(String id) async {
    final current = state.value ?? const <Learning>[];
    state = AsyncData([
      for (final item in current)
        if (item.id != id) item,
    ]);
    try {
      await ref.read(learningsRepositoryProvider).delete(id);
    } on Object {
      state = AsyncData(current);
      rethrow;
    }
  }
}

final learningsProvider =
    AsyncNotifierProvider<LearningsController, List<Learning>>(
      LearningsController.new,
      retry: _noRetry,
    );

Duration? _noRetry(int retryCount, Object error) => null;
