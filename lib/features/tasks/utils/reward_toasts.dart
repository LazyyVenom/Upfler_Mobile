import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

void showRewardToasts(BuildContext context, RewardSummary? rewards) {
  if (rewards == null) {
    return;
  }
  final empty =
      rewards.xp == 0 &&
      rewards.treats == 0 &&
      rewards.petXp == 0 &&
      rewards.chestTier == null &&
      !rewards.leveledUp;
  if (empty) {
    return;
  }
  final toast = UiToast.of(context);
  if (rewards.xp != 0) {
    toast.push(
      text: '+${rewards.xp} XP',
      icon: const FaIcon(FontAwesomeIcons.bolt, size: 12),
    );
  }
  if (rewards.treats != 0) {
    toast.push(
      text: '+${rewards.treats} treats',
      icon: const FaIcon(FontAwesomeIcons.coins, size: 12),
    );
  }
  final chest = rewards.chestTier;
  if (chest != null) {
    toast.push(
      text: '$chest chest',
      icon: const FaIcon(FontAwesomeIcons.boxOpen, size: 12),
    );
  }
  final newLevel = rewards.newLevel;
  if (rewards.leveledUp && newLevel != null) {
    toast.push(
      text: 'Level $newLevel',
      icon: const FaIcon(FontAwesomeIcons.trophy, size: 12),
    );
  }
}
