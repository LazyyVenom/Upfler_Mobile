import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_unit.dart';

class TrackersRepository {
  TrackersRepository(this._dio);
  final Dio _dio;

  Future<List<Tracker>> fetchAll() async {
    final res = await _dio.get<List<dynamic>>(Endpoints.progressTrackers);
    return [
      for (final j in res.data!) Tracker.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<Tracker> create(TrackerCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.progressTrackers,
      data: body.toJson(),
    );
    return Tracker.fromJson(res.data!);
  }

  Future<Tracker> update(String trackerId, TrackerUpdate body) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '${Endpoints.progressTrackers}/${pathSegment(trackerId)}',
      data: body.toPatchJson(),
    );
    return Tracker.fromJson(res.data!);
  }

  Future<void> delete(String trackerId) async {
    await _dio.delete<void>(
      '${Endpoints.progressTrackers}/${pathSegment(trackerId)}',
    );
  }

  Future<Tracker> addEntry(String trackerId, TrackerEntryCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '${Endpoints.progressTrackers}/${pathSegment(trackerId)}/entries',
      data: body.toJson(),
    );
    return Tracker.fromJson(res.data!);
  }

  Future<List<TrackerEntry>> fetchEntries(
    String trackerId, {
    int limit = 50,
  }) async {
    final res = await _dio.get<List<dynamic>>(
      '${Endpoints.progressTrackers}/${pathSegment(trackerId)}/entries',
      queryParameters: {'limit': limit},
    );
    return [
      for (final j in res.data!)
        TrackerEntry.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<void> deleteEntry(String trackerId, String entryId) async {
    await _dio.delete<void>(
      '${Endpoints.progressTrackers}/${pathSegment(trackerId)}/entries/${pathSegment(entryId)}',
    );
  }

  Future<Tracker> setValue(String trackerId, TrackerValueSet body) async {
    final res = await _dio.put<Map<String, dynamic>>(
      '${Endpoints.progressTrackers}/${pathSegment(trackerId)}/value',
      data: body.toJson(),
    );
    return Tracker.fromJson(res.data!);
  }

  Future<List<TrackerUnit>> fetchUnits() async {
    final res = await _dio.get<List<dynamic>>(Endpoints.trackerUnits);
    return [
      for (final j in res.data!)
        TrackerUnit.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<TrackerUnit> createUnit(TrackerUnitCreate body) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.trackerUnits,
      data: body.toJson(),
    );
    return TrackerUnit.fromJson(res.data!);
  }

  Future<void> deleteUnit(String unitId) async {
    await _dio.delete<void>('${Endpoints.trackerUnits}/${pathSegment(unitId)}');
  }
}

final trackersRepositoryProvider = Provider<TrackersRepository>(
  (ref) => TrackersRepository(ref.watch(dioProvider)),
);
