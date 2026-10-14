import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
                child: UiText(
                  '$tier (LVL $level)',
                  size: UiTextSize.xs,
                  weight: UiWeight.medium,
                  color: ui.textSecondary,
                  maxLines: 1,
                ),
              ),
              UiText(
                label,
                size: UiTextSize.s11,
                weight: UiWeight.medium,
                color: ui.textMuted,
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s1_5),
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
              child: UiText(
                '${levelName?.isNotEmpty == true ? levelName : tier} · LVL $level',
                size: UiTextSize.xs,
                weight: UiWeight.medium,
                color: ui.textSecondary,
              ),
            ),
            UiText(label, size: UiTextSize.s11, color: ui.textMuted),
          ],
        ),
        const SizedBox(height: UiSpace.s1_5),
        UiProgressCapsule(
          value: value,
          max: max,
          size: UiProgressCapsuleSize.sm,
        ),
      ],
    );
  }
}
