import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

void announceRewardsAndSyncXp(
  BuildContext context,
  WidgetRef ref,
  RewardSummary? rewards,
) {
  if (rewards != null && _hasReward(rewards)) {
    final toast = UiToast.of(context);
    if (rewards.xp != 0) {
      toast.push(
        icon: const FaIcon(FontAwesomeIcons.bolt, size: 12),
        text: '+${rewards.xp} XP',
      );
    }
    if (rewards.treats != 0) {
      toast.push(
        icon: const FaIcon(FontAwesomeIcons.coins, size: 12),
        text: '+${rewards.treats} treats',
      );
    }
    if (rewards.chestTier != null) {
      toast.push(
        icon: const FaIcon(FontAwesomeIcons.boxOpen, size: 12),
        text: '${rewards.chestTier} chest',
      );
    }
    if (rewards.leveledUp && rewards.newLevel != null) {
      toast.push(
        icon: const FaIcon(FontAwesomeIcons.trophy, size: 12),
        text: 'Level ${rewards.newLevel}',
      );
    }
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
