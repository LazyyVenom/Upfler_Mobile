import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/progress/data/trackers_repository.dart';
import 'package:upfler_mobile/features/progress/models/tracker_unit.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';

class CustomUnitsState {
  const CustomUnitsState({
    this.standardUnits = const [],
    this.customUnits = const [],
    this.loading = false,
    this.error,
  });

  final List<TrackerUnit> standardUnits;
  final List<TrackerUnit> customUnits;
  final bool loading;
  final String? error;

  CustomUnitsState copyWith({
    List<TrackerUnit>? standardUnits,
    List<TrackerUnit>? customUnits,
    bool? loading,
    String? error,
    bool clearError = false,
  }) {
    return CustomUnitsState(
      standardUnits: standardUnits ?? this.standardUnits,
      customUnits: customUnits ?? this.customUnits,
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class CustomUnitsController extends Notifier<CustomUnitsState> {
  int _fetchSeq = 0;

  @override
  CustomUnitsState build() {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) return const CustomUnitsState();
    Future.microtask(fetchUnits);
    return const CustomUnitsState(loading: true);
  }

  bool _stale(String? user) =>
      !ref.mounted || ref.read(currentUsernameProvider) != user;

  Future<void> fetchUnits() async {
    final user = ref.read(currentUsernameProvider);
    final seq = ++_fetchSeq;
    state = state.copyWith(loading: true, clearError: true);
    try {
      final units = await ref.read(trackersRepositoryProvider).fetchUnits();
      if (_stale(user) || seq != _fetchSeq) return;
      state = state.copyWith(
        standardUnits: units.where((u) => u.isSystem).toList(),
        customUnits: units.where((u) => !u.isSystem).toList(),
        loading: false,
      );
    } on Object catch (error) {
      if (_stale(user) || seq != _fetchSeq) return;
      state = state.copyWith(
        loading: false,
        error: apiErrorMessage(error, 'Failed to load units'),
      );
    }
  }

  Future<TrackerUnit?> addCustomUnit({
    required String label,
    String? value,
    UnitPosition? position,
  }) async {
    final user = ref.read(currentUsernameProvider);
    final cleanLabel = _clip(label.trim(), 40);
    final rawValue = value?.trim();
    final unitValue = _clip(
      rawValue == null || rawValue.isEmpty ? cleanLabel : rawValue,
      16,
    );
    final unitPosition =
        position ??
        (['₹', r'$', '€', '£'].contains(unitValue)
            ? UnitPosition.prefix
            : UnitPosition.suffix);
    state = state.copyWith(clearError: true);
    try {
      final created = await ref
          .read(trackersRepositoryProvider)
          .createUnit(
            TrackerUnitCreate(
              label: cleanLabel,
              value: unitValue,
              position: unitPosition,
            ),
          );
      if (_stale(user)) return null;
      state = state.copyWith(customUnits: [created, ...state.customUnits]);
      return created;
    } on Object catch (error) {
      if (!_stale(user)) {
        state = state.copyWith(
          error: apiErrorMessage(error, 'Failed to add unit'),
        );
      }
      return null;
    }
  }

  Future<void> removeCustomUnit(String id) async {
    final user = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    try {
      await ref.read(trackersRepositoryProvider).deleteUnit(id);
      if (_stale(user)) return;
      state = state.copyWith(
        customUnits: state.customUnits.where((u) => u.id != id).toList(),
      );
    } on Object catch (error) {
      if (!_stale(user)) {
        state = state.copyWith(
          error: apiErrorMessage(error, 'Failed to remove unit'),
        );
      }
    }
  }
}

final customUnitsProvider =
    NotifierProvider<CustomUnitsController, CustomUnitsState>(
      CustomUnitsController.new,
    );

String _clip(String text, int max) =>
    text.length > max ? text.substring(0, max) : text;
