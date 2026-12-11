import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/learnings/data/learnings_repository.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learning_categories_provider.dart';
import 'package:upfler_mobile/features/learnings/providers/learning_detail_provider.dart';

class LearningsController extends AsyncNotifier<List<Learning>> {
  @override
  Future<List<Learning>> build() async {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) return const [];
    return ref.read(learningsRepositoryProvider).list();
  }

  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  Future<Learning> add(LearningCreate body) async {
    final username = ref.read(currentUsernameProvider);
    final created = await ref.read(learningsRepositoryProvider).create(body);
    ref.track(AnalyticsEvents.learningCreated, {
      AnalyticsProps.source: LearningSource.form.name,
    });
    if (!_stillSignedInAs(username)) return created;
    ref.invalidate(learningCategoriesProvider);
    final current = state.value ?? const <Learning>[];
    state = AsyncData([created, ...current]);
    return created;
  }

  Future<Learning> edit(String id, LearningUpdate body) async {
    final username = ref.read(currentUsernameProvider);
    final updated = await ref
        .read(learningsRepositoryProvider)
        .update(id, body);
    if (ref.mounted) {
      ref.invalidate(learningDetailProvider(id));
      ref.invalidate(learningCategoriesProvider);
    }
    if (!_stillSignedInAs(username)) return updated;
    final current = state.value;
    if (current == null) return updated;
    state = AsyncData([
      for (final item in current)
        if (item.id == id) updated else item,
    ]);
    return updated;
  }

  Future<void> remove(String id) async {
    final username = ref.read(currentUsernameProvider);
    final current = state.value;
    if (current != null) {
      state = AsyncData([
        for (final item in current)
          if (item.id != id) item,
      ]);
    }
    try {
      await ref.read(learningsRepositoryProvider).delete(id);
    } on Object {
      if (current != null && _stillSignedInAs(username)) {
        state = AsyncData(current);
      }
      rethrow;
    }
    if (!ref.mounted) return;
    ref.invalidate(learningDetailProvider(id));
    if (current == null && _stillSignedInAs(username)) ref.invalidateSelf();
  }
}

final learningsProvider =
    AsyncNotifierProvider<LearningsController, List<Learning>>(
      LearningsController.new,
      retry: _noRetry,
    );

Duration? _noRetry(int retryCount, Object error) => null;
