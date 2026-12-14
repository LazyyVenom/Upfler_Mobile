import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/pets/models/adopt_pet_request.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_action.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/models/pets_me.dart';
import 'package:upfler_mobile/features/pets/models/rename_pet_request.dart';

class PetsRepository {
  PetsRepository(this._dio);
  final Dio _dio;

  Future<PetsMe> fetchMe() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.petsMe);
    return PetsMe.fromJson(res.data!);
  }

  Future<PetQuote> fetchQuote() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.petsQuote);
    return PetQuote.fromJson(res.data!);
  }

  Future<List<PetSpecies>> fetchSpecies() async {
    final res = await _dio.get<List<dynamic>>(Endpoints.petsSpecies);
    return [
      for (final j in res.data!) PetSpecies.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<Pet> adopt(AdoptPetRequest request) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.pets,
      data: request.toJson(),
    );
    return Pet.fromJson(res.data!);
  }

  Future<Pet> rename(String petId, String nickname) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '${Endpoints.pets}/${pathSegment(petId)}',
      data: RenamePetRequest(nickname: nickname).toJson(),
    );
    return Pet.fromJson(res.data!);
  }

  Future<Pet> makePrimary(String petId) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '${Endpoints.pets}/${pathSegment(petId)}/primary',
    );
    return Pet.fromJson(res.data!);
  }

  Future<PetAction> feed(String petId) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '${Endpoints.pets}/${pathSegment(petId)}/feed',
    );
    return PetAction.fromJson(res.data!);
  }

  Future<PetAction> interact(String petId) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '${Endpoints.pets}/${pathSegment(petId)}/interact',
    );
    return PetAction.fromJson(res.data!);
  }

  Future<PetAction> dailyVisit() async {
    final res = await _dio.post<Map<String, dynamic>>(Endpoints.petsDailyVisit);
    return PetAction.fromJson(res.data!);
  }
}

final petsRepositoryProvider = Provider<PetsRepository>(
  (ref) => PetsRepository(ref.watch(dioProvider)),
);
