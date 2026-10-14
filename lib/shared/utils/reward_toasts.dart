import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

void announceRewards(BuildContext context, RewardSummary? rewards) {
  if (rewards == null) {
    return;
  }
  final chestTier = rewards.chestTier;
  final hasChest = chestTier != null && chestTier.isNotEmpty;
  final empty =
      rewards.xp == 0 &&
      rewards.treats == 0 &&
      rewards.petXp == 0 &&
      !hasChest &&
      !rewards.leveledUp;
  if (empty) {
    return;
  }

  final toast = UiToast.of(context);
  if (rewards.xp != 0) {
    toast.push(
      icon: const FaIcon(FontAwesomeIcons.bolt, size: UiIconSize.sm),
      text: '+${rewards.xp} XP',
    );
  }
  if (rewards.treats != 0) {
    toast.push(
      icon: const FaIcon(FontAwesomeIcons.coins, size: UiIconSize.sm),
      text: '+${rewards.treats} treats',
    );
  }
  if (hasChest) {
    toast.push(
      icon: const FaIcon(FontAwesomeIcons.boxOpen, size: UiIconSize.sm),
      text: '$chestTier chest',
    );
  }
  final newLevel = rewards.newLevel;
  if (rewards.leveledUp && newLevel != null) {
    toast.push(
      icon: const FaIcon(FontAwesomeIcons.trophy, size: UiIconSize.sm),
      text: 'Level $newLevel',
    );
  }
}
