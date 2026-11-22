import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pet_reaction_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';

void refreshAfterRewards(Ref ref, RewardSummary? rewards) {
  _refreshAfterRewards(
    rewards,
    invalidateRewardState: () {
      ref
        ..invalidate(xpStatusProvider)
        ..invalidate(xpHistoryProvider)
        ..invalidate(rewardHistoryProvider)
        ..invalidate(petQuoteProvider);
    },
    fetchPets: () => ref.read(petsProvider.notifier).fetchPets(),
    reactPet: () => ref.read(petReactionProvider.notifier).react(),
    treasureLoaded: () => ref.read(treasureProvider).loaded,
    fetchTreasure: () => ref.read(treasureProvider.notifier).fetchTreasure(),
  );
}

void refreshAfterRewardsFromWidget(WidgetRef ref, RewardSummary? rewards) {
  _refreshAfterRewards(
    rewards,
    invalidateRewardState: () {
      ref
        ..invalidate(xpStatusProvider)
        ..invalidate(xpHistoryProvider)
        ..invalidate(rewardHistoryProvider)
        ..invalidate(petQuoteProvider);
    },
    fetchPets: () => ref.read(petsProvider.notifier).fetchPets(),
    reactPet: () => ref.read(petReactionProvider.notifier).react(),
    treasureLoaded: () => ref.read(treasureProvider).loaded,
    fetchTreasure: () => ref.read(treasureProvider.notifier).fetchTreasure(),
  );
}

void _refreshAfterRewards(
  RewardSummary? rewards, {
  required void Function() invalidateRewardState,
  required Future<void> Function() fetchPets,
  required void Function() reactPet,
  required bool Function() treasureLoaded,
  required Future<void> Function() fetchTreasure,
}) {
  invalidateRewardState();
  unawaited(fetchPets());
  if ((rewards?.petXp ?? 0) > 0) {
    reactPet();
  }
  if (_grantsTreasure(rewards) && treasureLoaded()) {
    unawaited(fetchTreasure());
  }
}

bool _grantsTreasure(RewardSummary? rewards) {
  return rewards != null && (rewards.hasChest || rewards.leveledUp);
}
