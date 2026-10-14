import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/interests_repository.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';

@immutable
class InterestsState {
  const InterestsState({
    required this.categories,
    required this.initial,
    required this.selected,
  });

  const InterestsState.empty()
    : categories = const [],
      initial = const {},
      selected = const {};

  final List<Category> categories;
  final Set<String> initial;
  final Set<String> selected;

  List<String> get added => selected.difference(initial).toList();

  List<String> get removed => initial.difference(selected).toList();

  bool get hasChanges => added.isNotEmpty || removed.isNotEmpty;

  InterestsState copyWith({Set<String>? initial, Set<String>? selected}) {
    return InterestsState(
      categories: categories,
      initial: initial ?? this.initial,
      selected: selected ?? this.selected,
    );
  }
}

Future<Object?> _attempt(Future<void> Function() operation) async {
  try {
    await operation();
    return null;
  } on Object catch (error) {
    return error;
  }
}

class InterestsController extends AsyncNotifier<InterestsState> {
  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  @override
  Future<InterestsState> build() async {
    if (ref.watch(currentUsernameProvider) == null) {
      return const InterestsState.empty();
    }
    final repository = ref.watch(interestsRepositoryProvider);
    final (all, mine) = await (
      repository.fetchCategories(),
      repository.fetchMyInterests(),
    ).wait;
    final ids = {for (final category in mine.items) category.id};
    return InterestsState(categories: all.items, initial: ids, selected: ids);
  }

  void toggle(String id) {
    final current = state.value;
    if (current == null) {
      return;
    }
    final selected = {...current.selected};
    if (!selected.remove(id)) {
      selected.add(id);
    }
    state = AsyncData(current.copyWith(selected: selected));
  }

  Future<void> commit() async {
    final current = state.value;
    if (current == null || !current.hasChanges) {
      return;
    }
    final account = ref.read(currentUsernameProvider);
    final repository = ref.read(interestsRepositoryProvider);
    final added = current.added;
    final removed = current.removed;
    final addResults = await Future.wait([
      for (final id in added) _attempt(() => repository.addInterest(id)),
    ]);
    final removeResults = await Future.wait([
      for (final id in removed) _attempt(() => repository.removeInterest(id)),
    ]);

    Object? failure;
    final persisted = {...current.initial};
    for (var i = 0; i < added.length; i++) {
      if (addResults[i] == null) {
        persisted.add(added[i]);
      } else {
        failure ??= addResults[i];
      }
    }
    for (var i = 0; i < removed.length; i++) {
      if (removeResults[i] == null) {
        persisted.remove(removed[i]);
      } else {
        failure ??= removeResults[i];
      }
    }
    if (_stillSignedInAs(account)) {
      final latest = state.value;
      if (latest != null) {
        state = AsyncData(latest.copyWith(initial: persisted));
      }
    }
    if (failure != null) {
      throw failure;
    }
  }
}

final interestsProvider =
    AsyncNotifierProvider<InterestsController, InterestsState>(
      InterestsController.new,
    );
