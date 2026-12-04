import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/data/pets_repository.dart';
import 'package:upfler_mobile/features/pets/models/adopt_pet_request.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_action.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';

final class PetsState {
  const PetsState({
    this.pets = const [],
    this.species = const [],
    this.treats = 0,
    this.visitedToday = false,
    this.quote,
    this.loading = false,
    this.error,
    this.loadError,
  });

  final List<Pet> pets;
  final List<PetSpecies> species;
  final int treats;
  final bool visitedToday;
  final Quote? quote;
  final bool loading;
  final String? error;
  final Object? loadError;

  Pet? get primary {
    for (final pet in pets) {
      if (pet.isPrimary) {
        return pet;
      }
    }
    return pets.isEmpty ? null : pets.first;
  }

  PetsState copyWith({
    List<Pet>? pets,
    List<PetSpecies>? species,
    int? treats,
    bool? visitedToday,
    Quote? quote,
    bool clearQuote = false,
    bool? loading,
    String? error,
    bool clearError = false,
    Object? loadError,
    bool clearLoadError = false,
  }) {
    return PetsState(
      pets: pets ?? this.pets,
      species: species ?? this.species,
      treats: treats ?? this.treats,
      visitedToday: visitedToday ?? this.visitedToday,
      quote: clearQuote ? null : (quote ?? this.quote),
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      loadError: clearLoadError ? null : (loadError ?? this.loadError),
    );
  }
}

List<Pet> upsertPet(List<Pet> pets, Pet pet) {
  final exists = pets.any((p) => p.id == pet.id);
  final next = exists
      ? [for (final p in pets) p.id == pet.id ? pet : p]
      : [...pets, pet];
  if (!pet.isPrimary) {
    return next;
  }
  return [
    for (final p in next) p.id == pet.id ? p : p.copyWith(isPrimary: false),
  ];
}

final class PetsController extends Notifier<PetsState> {
  bool _visitInFlight = false;

  PetsRepository get _repo => ref.read(petsRepositoryProvider);

  bool _stillSignedInAs(String? username) =>
      ref.read(currentUsernameProvider) == username;

  @override
  PetsState build() {
    ref.watch(currentUsernameProvider);
    _visitInFlight = false;
    return const PetsState();
  }

  Future<void> fetchPets() async {
    final username = ref.read(currentUsernameProvider);
    state = state.copyWith(loading: true);
    try {
      final data = await _repo.fetchMe();
      if (!_stillSignedInAs(username)) {
        return;
      }
      state = state.copyWith(
        pets: data.pets,
        treats: data.treats,
        visitedToday: data.visitedToday,
        quote: data.quote,
        clearQuote: data.quote == null,
        loading: false,
        clearError: true,
        clearLoadError: true,
      );
    } on Object catch (error) {
      if (!_stillSignedInAs(username) || isCancelled(error)) {
        return;
      }
      state = state.copyWith(
        loading: false,
        error: apiErrorMessage(error, 'Failed to load companions'),
        loadError: error,
      );
    }
  }

  Future<void> fetchSpecies() async {
    final username = ref.read(currentUsernameProvider);
    try {
      final species = await _repo.fetchSpecies();
      if (_stillSignedInAs(username)) {
        state = state.copyWith(species: species);
      }
    } on Object catch (error) {
      if (!_stillSignedInAs(username) || isCancelled(error)) {
        return;
      }
      state = state.copyWith(
        error: apiErrorMessage(error, 'Failed to load species'),
      );
    }
  }

  Future<bool> setPrimary(String petId) async {
    final username = ref.read(currentUsernameProvider);
    try {
      final pet = await _repo.makePrimary(petId);
      if (!_stillSignedInAs(username)) {
        return false;
      }
      _applyPet(pet);
      return true;
    } on Object catch (error) {
      _fail(username, error, 'Failed to switch companion');
      return false;
    }
  }

  Future<bool> rename(String petId, String nickname) async {
    final username = ref.read(currentUsernameProvider);
    try {
      final pet = await _repo.rename(petId, nickname);
      if (!_stillSignedInAs(username)) {
        return false;
      }
      _applyPet(pet);
      return true;
    } on Object catch (error) {
      _fail(username, error, 'Failed to rename companion');
      return false;
    }
  }

  Future<Pet?> adopt({required String speciesId, String? nickname}) async {
    final username = ref.read(currentUsernameProvider);
    try {
      final pet = await _repo.adopt(
        AdoptPetRequest(speciesId: speciesId, nickname: nickname),
      );
      ref.track(AnalyticsEvents.petAdopted, {
        AnalyticsProps.speciesId: speciesId,
      });
      if (!_stillSignedInAs(username)) {
        return null;
      }
      _applyPet(pet);
      await Future.wait([fetchPets(), fetchSpecies()]);
      return pet;
    } on Object catch (error) {
      _fail(username, error, 'Failed to adopt companion');
      return null;
    }
  }

  Future<PetAction?> feed(String petId) async {
    final username = ref.read(currentUsernameProvider);
    try {
      final action = await _repo.feed(petId);
      if (!_stillSignedInAs(username)) {
        return null;
      }
      _applyAction(action);
      return action;
    } on Object catch (error) {
      _fail(username, error, 'Failed to feed companion');
      return null;
    }
  }

  Future<PetAction?> interact(String petId) async {
    final username = ref.read(currentUsernameProvider);
    try {
      final action = await _repo.interact(petId);
      if (!_stillSignedInAs(username)) {
        return null;
      }
      _applyAction(action);
      return action;
    } on Object catch (error) {
      _fail(username, error, 'Failed to bond with companion');
      return null;
    }
  }

  Future<PetAction?> recordDailyVisit() async {
    if (state.visitedToday || _visitInFlight) {
      return null;
    }
    _visitInFlight = true;
    final username = ref.read(currentUsernameProvider);
    try {
      final action = await _repo.dailyVisit();
      if (!_stillSignedInAs(username)) {
        return null;
      }
      _applyAction(action);
      state = state.copyWith(visitedToday: true);
      return action;
    } on Object catch (error) {
      _fail(username, error, 'Failed to record visit');
      return null;
    } finally {
      _visitInFlight = false;
    }
  }

  void _applyPet(Pet pet) {
    state = state.copyWith(pets: upsertPet(state.pets, pet), clearError: true);
  }

  void _applyAction(PetAction action) {
    state = state.copyWith(
      pets: upsertPet(state.pets, action.pet),
      treats: action.treats,
      clearError: true,
    );
  }

  void _fail(String? username, Object error, String fallback) {
    if (!_stillSignedInAs(username) || isCancelled(error)) {
      return;
    }
    state = state.copyWith(error: apiErrorMessage(error, fallback));
  }
}

final petsProvider = NotifierProvider<PetsController, PetsState>(
  PetsController.new,
);
