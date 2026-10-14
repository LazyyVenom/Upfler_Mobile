import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class CelebrationRewards extends StatelessWidget {
  const CelebrationRewards({super.key, required this.rewards});

  final RewardSummary? rewards;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final value = rewards;
    if (value == null || (value.xp == 0 && value.treats == 0)) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: UiSpace.s3,
      children: [
        if (value.xp != 0)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: UiSpace.s1,
            children: [
              FaIcon(
                FontAwesomeIcons.bolt,
                size: UiIconSize.sm,
                color: ui.textSecondary,
              ),
              UiText(
                '+${value.xp} XP',
                size: UiTextSize.xs,
                weight: UiWeight.bold,
                color: ui.textSecondary,
              ),
            ],
          ),
        if (value.treats != 0)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: UiSpace.s1,
            children: [
              FaIcon(
                FontAwesomeIcons.coins,
                size: UiIconSize.sm,
                color: ui.textSecondary,
              ),
              UiText(
                '+${value.treats}',
                size: UiTextSize.xs,
                weight: UiWeight.bold,
                color: ui.textSecondary,
              ),
            ],
          ),
      ],
    );
  }
}
