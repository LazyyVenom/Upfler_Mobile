import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_refresh.dart';
import 'package:upfler_mobile/shared/utils/reward_toasts.dart';

void announceRewardsAndSyncXp(
  BuildContext context,
  WidgetRef ref,
  RewardSummary? rewards,
) {
  announceRewards(context, rewards);
  refreshAfterRewardsFromWidget(ref, rewards);
}
