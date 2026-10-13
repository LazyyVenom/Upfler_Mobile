import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/gamification/data/gamification_repository.dart';
import 'package:upfler_mobile/features/gamification/models/reward_event.dart';
import 'package:upfler_mobile/features/gamification/models/xp_status.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

const xpHistoryDays = 30;

final xpStatusProvider = FutureProvider<XpStatus?>((ref) async {
  final username = ref.watch(currentUsernameProvider);
  if (username == null) return null;
  return ref.read(gamificationRepositoryProvider).fetchXp();
});

final xpHistoryProvider = FutureProvider<Map<String, int>>((ref) async {
  final username = ref.watch(currentUsernameProvider);
  final timeZone = ref.watch(profileTimeZoneProvider);
  if (username == null) return const {};
  final points = await ref
      .read(gamificationRepositoryProvider)
      .fetchXpHistory(days: xpHistoryDays);
  final today = todayKey(timeZone);
  final filled = <String, int>{
    for (var i = xpHistoryDays - 1; i >= 0; i--) shiftDateKey(today, -i): 0,
  };
  for (final point in points) {
    filled[point.date] = point.xp;
  }
  return filled;
});

final rewardHistoryProvider = FutureProvider<List<RewardEvent>>((ref) async {
  final username = ref.watch(currentUsernameProvider);
  if (username == null) return const [];
  return ref.read(gamificationRepositoryProvider).fetchRewards(limit: 20);
});
