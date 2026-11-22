import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/shared/widgets/ui_reward_burst.dart';

List<UiRewardBurstItem> rewardBurstItems(RewardSummary rewards) {
  final newLevel = rewards.newLevel;
  final chestTier = rewards.chestTier;
  return [
    if (rewards.xp != 0)
      UiRewardBurstItem(
        icon: FontAwesomeIcons.bolt,
        label: '${rewards.xp > 0 ? '+' : ''}${rewards.xp} XP',
      ),
    if (rewards.treats != 0)
      UiRewardBurstItem(
        icon: FontAwesomeIcons.coins,
        label: '${rewards.treats > 0 ? '+' : ''}${rewards.treats}',
      ),
    if (rewards.petXp > 0)
      UiRewardBurstItem(
        icon: FontAwesomeIcons.paw,
        label: '+${rewards.petXp} pet XP',
      ),
    if (rewards.hasChest && chestTier != null)
      UiRewardBurstItem(
        icon: FontAwesomeIcons.boxOpen,
        label: '${_titleCase(chestTier)} chest',
      ),
    if (rewards.leveledUp && newLevel != null)
      UiRewardBurstItem(
        icon: FontAwesomeIcons.trophy,
        label: 'Level $newLevel',
      ),
  ];
}

String _titleCase(String value) {
  if (value.isEmpty) return value;
  return value[0].toUpperCase() + value.substring(1).toLowerCase();
}

void announceRewards(
  BuildContext context,
  RewardSummary? rewards, {
  bool anchored = true,
}) {
  if (rewards == null || !context.mounted) {
    return;
  }
  final items = rewardBurstItems(rewards);
  if (items.isEmpty) {
    return;
  }
  UiRewardBurst.show(
    context,
    items: items,
    emphasized: rewards.leveledUp || rewards.hasChest,
    anchored: anchored,
  );
}
