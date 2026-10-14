import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/shared/utils/reward_toasts.dart';

void announceRewardsAndSyncXp(
  BuildContext context,
  WidgetRef ref,
  RewardSummary? rewards,
) {
  if (rewards != null && _hasReward(rewards)) {
    announceRewards(context, rewards);
    ref.invalidate(rewardHistoryProvider);
    ref.invalidate(xpHistoryProvider);
  }
  ref.invalidate(xpStatusProvider);
}

bool _hasReward(RewardSummary rewards) =>
    rewards.xp != 0 ||
    rewards.treats != 0 ||
    rewards.petXp != 0 ||
    rewards.chestTier != null ||
    rewards.leveledUp;
