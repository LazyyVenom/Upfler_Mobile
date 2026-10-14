import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';

void refreshAfterRewards(Ref ref, RewardSummary? rewards) {
  ref
    ..invalidate(xpStatusProvider)
    ..invalidate(xpHistoryProvider)
    ..invalidate(rewardHistoryProvider);
  unawaited(ref.read(petsProvider.notifier).fetchPets());
  if (_grantsTreasure(rewards)) {
    unawaited(ref.read(treasureProvider.notifier).fetchTreasure());
  }
}

void refreshAfterRewardsFromWidget(WidgetRef ref, RewardSummary? rewards) {
  ref
    ..invalidate(xpStatusProvider)
    ..invalidate(xpHistoryProvider)
    ..invalidate(rewardHistoryProvider);
  unawaited(ref.read(petsProvider.notifier).fetchPets());
  if (_grantsTreasure(rewards)) {
    unawaited(ref.read(treasureProvider.notifier).fetchTreasure());
  }
}

bool _grantsTreasure(RewardSummary? rewards) {
  return rewards != null && (rewards.hasChest || rewards.leveledUp);
}
