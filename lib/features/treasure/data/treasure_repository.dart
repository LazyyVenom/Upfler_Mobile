import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/treasure/models/catalog.dart';
import 'package:upfler_mobile/features/treasure/models/chest_opening.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/models/daily_claim.dart';
import 'package:upfler_mobile/features/treasure/models/treasure_me.dart';

class TreasureRepository {
  TreasureRepository(this._dio);
  final Dio _dio;

  Future<TreasureMe> fetchMe() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.treasureMe);
    return TreasureMe.fromJson(res.data!);
  }

  Future<ChestOpening> openChest(ChestTier tier) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '${Endpoints.treasureChests}/${tier.name.toUpperCase()}/open',
    );
    return ChestOpening.fromJson(res.data!);
  }

  Future<DailyClaim> claimDaily() async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.treasureDailyClaim,
    );
    return DailyClaim.fromJson(res.data!);
  }

  Future<TreasureCatalog> fetchCatalog() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.treasureCatalog);
    return TreasureCatalog.fromJson(res.data!);
  }

  Future<List<ChestOpening>> fetchHistory({int limit = 20}) async {
    final res = await _dio.get<List<dynamic>>(
      Endpoints.treasureHistory,
      queryParameters: {'limit': limit},
    );
    return [
      for (final j in res.data!)
        ChestOpening.fromJson(j as Map<String, dynamic>),
    ];
  }
}

final treasureRepositoryProvider = Provider<TreasureRepository>(
  (ref) => TreasureRepository(ref.watch(dioProvider)),
);
