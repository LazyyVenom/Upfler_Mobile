import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/gamification/models/reward_event.dart';
import 'package:upfler_mobile/features/gamification/models/wallet.dart';
import 'package:upfler_mobile/features/gamification/models/xp_history_point.dart';
import 'package:upfler_mobile/features/gamification/models/xp_status.dart';

class GamificationRepository {
  GamificationRepository(this._dio);
  final Dio _dio;

  Future<XpStatus> fetchXp() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.mineXp);
    return XpStatus.fromJson(res.data!);
  }

  Future<List<XpHistoryPoint>> fetchXpHistory({int days = 30}) async {
    final res = await _dio.get<List<dynamic>>(
      Endpoints.xpHistory,
      queryParameters: {'days': days},
    );
    return [
      for (final j in res.data!)
        XpHistoryPoint.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<List<RewardEvent>> fetchRewards({int limit = 20}) async {
    final res = await _dio.get<List<dynamic>>(
      Endpoints.rewardsMe,
      queryParameters: {'limit': limit},
    );
    return [
      for (final j in res.data!)
        RewardEvent.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<Wallet> fetchWallet() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.walletMe);
    return Wallet.fromJson(res.data!);
  }
}

final gamificationRepositoryProvider = Provider<GamificationRepository>(
  (ref) => GamificationRepository(ref.watch(dioProvider)),
);
