import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/near/models/near.dart';

class NearRepository {
  NearRepository(this._dio);

  final Dio _dio;

  Future<NearSettings> fetchSettings() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.nearMe);
    return NearSettings.fromJson(res.data!);
  }

  Future<NearSettings> turnOn({required int cityId, String? birthDate}) async {
    final res = await _dio.put<Map<String, dynamic>>(
      Endpoints.nearMe,
      data: {'city_id': cityId, 'birth_date': ?birthDate},
    );
    return NearSettings.fromJson(res.data!);
  }

  Future<void> turnOff() => _dio.delete<void>(Endpoints.nearMe);

  Future<List<City>> searchCities(String query) async {
    final res = await _dio.get<List<dynamic>>(
      Endpoints.nearCities,
      queryParameters: {'query': query},
    );
    return [
      for (final city in res.data!) City.fromJson(city as Map<String, dynamic>),
    ];
  }

  Future<NearPeople> fetchPeople({String? habitId}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.nearPeople,
      queryParameters: {'habit_id': ?habitId},
    );
    return NearPeople.fromJson(res.data!);
  }

  Future<NearHabitCount> countForHabit(String templateId) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.nearHabits}/${pathSegment(templateId)}',
    );
    final data = res.data!;
    return (enabled: data['enabled'] as bool, count: data['count'] as int);
  }
}

final nearRepositoryProvider = Provider<NearRepository>(
  (ref) => NearRepository(ref.watch(dioProvider)),
);
