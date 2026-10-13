import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/timer/models/session_celebration.dart';
import 'package:upfler_mobile/features/timer/widgets/celebration_rewards.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: FaIcon(
              FontAwesomeIcons.circleCheck,
              size: 16,
              color: ui.success,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  'Session Completed',
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${celebration.formattedAmount} to ${celebration.habitName}',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: CelebrationRewards(rewards: celebration.rewards),
                ),
              ],
            ),
          ),
          UiPressable(
            onTap: onDismiss,
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(4),
              child: FaIcon(
                FontAwesomeIcons.xmark,
                size: 12,
                color: ui.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
