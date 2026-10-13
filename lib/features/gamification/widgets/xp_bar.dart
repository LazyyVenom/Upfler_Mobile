import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class XpBar extends StatelessWidget {
  const XpBar({
    super.key,
    required this.level,
    required this.tier,
    required this.xpIntoLevel,
    required this.isMaxLevel,
    this.levelName,
    this.xpForNextLevel,
    this.compact = false,
  });

  final int level;
  final String tier;
  final String? levelName;
  final int xpIntoLevel;
  final int? xpForNextLevel;
  final bool isMaxLevel;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final next = xpForNextLevel;
    final max = isMaxLevel || next == null ? 1 : next;
    final value = isMaxLevel
        ? 1
        : next == null
        ? 0
        : xpIntoLevel;
    final label = isMaxLevel
        ? 'MAX'
        : next == null
        ? ''
        : '$xpIntoLevel / $next XP';

    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '$tier (LVL $level)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                label,
                style: uiTextStyle(
                  context,
                  fontSize: 11,
                  lineHeight: 14,
                  color: ui.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          UiProgressCapsule(value: value, max: max),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                '${levelName?.isNotEmpty == true ? levelName : tier} · LVL $level',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              label,
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        UiProgressCapsule(
          value: value,
          max: max,
          size: UiProgressCapsuleSize.sm,
        ),
      ],
    );
  }
}
