import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/timer/models/session_celebration.dart';
import 'package:upfler_mobile/features/timer/widgets/celebration_rewards.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class FocusCelebrationCard extends StatelessWidget {
  const FocusCelebrationCard({
    super.key,
    required this.celebration,
    required this.onDismiss,
  });

  final SessionCelebration celebration;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UiSpace.s4),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.success.withValues(alpha: 0.12),
              borderRadius: UiRadius.brXl,
            ),
            child: FaIcon(
              FontAwesomeIcons.circleCheck,
              size: UiIconSize.lg,
              color: ui.success,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s0_5,
              children: [
                UiText(
                  'Session Completed',
                  size: UiTextSize.sm,
                  weight: UiWeight.bold,
                  color: ui.textHeading,
                ),
                UiText(
                  '${celebration.formattedAmount} to ${celebration.habitName}',
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: UiSpace.s1),
                  child: CelebrationRewards(rewards: celebration.rewards),
                ),
              ],
            ),
          ),
          UiPressable(
            onTap: onDismiss,
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(UiSpace.s1),
              child: FaIcon(
                FontAwesomeIcons.xmark,
                size: UiIconSize.sm,
                color: ui.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
