import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    final style = uiTextStyle(
      context,
      fontSize: 12,
      lineHeight: 16,
      color: ui.textSecondary,
      fontWeight: FontWeight.w700,
    );
    return Wrap(
      spacing: 12,
      children: [
        if (value.xp != 0)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              FaIcon(FontAwesomeIcons.bolt, size: 11, color: ui.textSecondary),
              Text('+${value.xp} XP', style: style),
            ],
          ),
        if (value.treats != 0)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              FaIcon(FontAwesomeIcons.coins, size: 11, color: ui.textSecondary),
              Text('+${value.treats}', style: style),
            ],
          ),
      ],
    );
  }
}
