import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/progress/data/trackers_repository.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';

const trackerWarningStartingValue = 'Tracker created, starting value not saved';

class CustomProgressState {
  const CustomProgressState({
    this.items = const [],
    this.entriesById = const {},
    this.loading = false,
    this.error,
    this.loadError,
  });

  final List<Tracker> items;
  final Map<String, List<TrackerEntry>> entriesById;
  final bool loading;
  final String? error;
  final Object? loadError;

  CustomProgressState copyWith({
    List<Tracker>? items,
    Map<String, List<TrackerEntry>>? entriesById,
    bool? loading,
    String? error,
    bool clearError = false,
    Object? loadError,
  }) {
    return CustomProgressState(
      items: items ?? this.items,
      entriesById: entriesById ?? this.entriesById,
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      loadError: clearError ? null : (loadError ?? this.loadError),
    );
  }
}

class CustomProgressController extends Notifier<CustomProgressState> {
  final Map<String, int> _writeSeq = {};
  int _fetchSeq = 0;

  @override
  CustomProgressState build() {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) return const CustomProgressState();
    Future.microtask(fetchItems);
    return const CustomProgressState(loading: true);
  }

  TrackersRepository get _repo => ref.read(trackersRepositoryProvider);

  bool _stale(String? user) =>
      !ref.mounted || ref.read(currentUsernameProvider) != user;

  int _nextWrite(String id) {
    final seq = (_writeSeq[id] ?? 0) + 1;
    _writeSeq[id] = seq;
    return seq;
  }

  void clearError() => state = state.copyWith(clearError: true);

  void _replaceItem(Tracker tracker) {
    state = state.copyWith(
      items: [
        for (final item in state.items)
          if (item.id == tracker.id) tracker else item,
      ],
    );
  }

  void _failed(Object error, String fallback) {
    state = state.copyWith(error: apiErrorMessage(error, fallback));
  }

  Future<bool> fetchItems() async {
    final user = ref.read(currentUsernameProvider);
    final seq = ++_fetchSeq;
    state = state.copyWith(loading: true, clearError: true);
    try {
      final trackers = await _repo.fetchAll();
      if (_stale(user)) return false;
      if (seq != _fetchSeq) return true;
      state = state.copyWith(items: trackers, loading: false);
      return true;
    } on Object catch (error) {
      if (_stale(user) || seq != _fetchSeq) return false;
      state = state.copyWith(
        loading: false,
        error: apiErrorMessage(error, 'Failed to load trackers'),
        loadError: error,
      );
      return false;
    }
  }

  Future<void> fetchEntries(String id) async {
    final user = ref.read(currentUsernameProvider);
    try {
      final entries = await _repo.fetchEntries(id);
      if (_stale(user)) return;
      state = state.copyWith(entriesById: {...state.entriesById, id: entries});
    } on Object catch (error) {
      if (_stale(user)) return;
      state = state.copyWith(
        entriesById: {...state.entriesById, id: state.entriesById[id] ?? []},
        error: apiErrorMessage(error, 'Failed to load history'),
      );
    }
  }

  Future<bool> addItem(TrackerCreate body, {double currentValue = 0}) async {
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    final Tracker created;
    try {
      created = await _repo.create(body);
    } on Object catch (error) {
      if (!_stale(user)) _failed(error, 'Failed to create tracker');
      return false;
    }
    if (_stale(user)) return false;
    state = state.copyWith(items: [...state.items, created]);
    if (currentValue > 0) {
      try {
        final withValue = await _repo.setValue(
          created.id,
          TrackerValueSet(value: currentValue),
        );
        if (_stale(user)) return false;
        _replaceItem(withValue);
      } on Object catch (error) {
        if (_stale(user)) return false;
        state = state.copyWith(
          error: apiErrorMessage(error, trackerWarningStartingValue),
        );
      }
    }
    return true;
  }

  Future<bool> addProgress(String id, double amount, {String? note}) async {
    if (amount == 0) return false;
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    final seq = _nextWrite(id);
    try {
      final tracker = await _repo.addEntry(
        id,
        TrackerEntryCreate(amount: amount, note: _cleanNote(note)),
      );
      if (_stale(user)) return false;
      if (_writeSeq[id] == seq) _replaceItem(tracker);
      if (state.entriesById.containsKey(id)) await fetchEntries(id);
      return !_stale(user);
    } on Object catch (error) {
      if (!_stale(user)) _failed(error, 'Failed to log progress');
      return false;
    }
  }

  Future<bool> setCurrentValue(String id, double value, {String? note}) async {
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    final seq = _nextWrite(id);
    try {
      final tracker = await _repo.setValue(
        id,
        TrackerValueSet(value: value, note: _cleanNote(note)),
      );
      if (_stale(user)) return false;
      if (_writeSeq[id] == seq) _replaceItem(tracker);
      if (state.entriesById.containsKey(id)) await fetchEntries(id);
      return !_stale(user);
    } on Object catch (error) {
      if (!_stale(user)) _failed(error, 'Failed to update value');
      return false;
    }
  }

  Future<bool> updateItem(
    String id,
    TrackerUpdate body, {
    double? currentValue,
  }) async {
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    try {
      final patched = await _repo.update(id, body);
      if (_stale(user)) return false;
      _replaceItem(patched);
      if (currentValue != null && currentValue != patched.currentValue) {
        final withValue = await _repo.setValue(
          id,
          TrackerValueSet(value: currentValue),
        );
        if (_stale(user)) return false;
        _replaceItem(withValue);
        if (state.entriesById.containsKey(id)) await fetchEntries(id);
      }
      return !_stale(user);
    } on Object catch (error) {
      if (!_stale(user)) _failed(error, 'Failed to update tracker');
      return false;
    }
  }

  Future<bool> deleteItem(String id) async {
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    try {
      await _repo.delete(id);
      if (_stale(user)) return false;
      state = state.copyWith(
        items: state.items.where((item) => item.id != id).toList(),
        entriesById: Map.of(state.entriesById)..remove(id),
      );
      return true;
    } on Object catch (error) {
      if (!_stale(user)) _failed(error, 'Failed to delete tracker');
      return false;
    }
  }

  Future<bool> deleteLog(String itemId, String logId) async {
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    try {
      await _repo.deleteEntry(itemId, logId);
      if (_stale(user)) return false;
      state = state.copyWith(
        entriesById: {
          ...state.entriesById,
          itemId: [
            for (final entry
                in state.entriesById[itemId] ?? const <TrackerEntry>[])
              if (entry.id != logId) entry,
          ],
        },
      );
      return await fetchItems();
    } on Object catch (error) {
      if (!_stale(user)) _failed(error, 'Failed to delete entry');
      return false;
    }
  }
}

String? _cleanNote(String? note) {
  final trimmed = note?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

final customProgressProvider =
    NotifierProvider<CustomProgressController, CustomProgressState>(
      CustomProgressController.new,
    );
