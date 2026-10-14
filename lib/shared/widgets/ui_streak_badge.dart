import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';

enum UiStreakBadgeSize { xs, sm, md, lg }

enum UiStreakBadgeVariant { clean, pill }

enum UiStreakPeriod { daily, weekly, monthly }

class UiStreakBadge extends StatelessWidget {
  const UiStreakBadge({
    super.key,
    required this.streak,
    this.size = UiStreakBadgeSize.sm,
    this.suffix = '',
    this.showZero = false,
    this.variant = UiStreakBadgeVariant.clean,
    this.period = UiStreakPeriod.daily,
  });

  final int? streak;
  final UiStreakBadgeSize size;
  final String suffix;
  final bool showZero;
  final UiStreakBadgeVariant variant;
  final UiStreakPeriod period;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final current = streak;
    if (current == null || (!showZero && current <= 0)) {
      return const SizedBox.shrink();
    }
    final spec = _UiStreakSpec.of(size, MediaQuery.sizeOf(context).width);
    final pill = variant == UiStreakBadgeVariant.pill;

    return Tooltip(
      message: '$current ${_periodLabel(period)} Streak',
      child: Container(
        padding: pill
            ? const EdgeInsets.symmetric(
                horizontal: UiSpace.s1_5,
                vertical: UiSpace.s0_5,
              )
            : null,
        decoration: pill
            ? BoxDecoration(
                color: ui.warning.withValues(alpha: 0.1),
                border: Border.all(
                  color: ui.warning.withValues(alpha: 0.2),
                  width: UiBorder.width,
                ),
                borderRadius: UiRadius.brMd,
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: spec.gap,
          children: [
            FaIcon(
              FontAwesomeIcons.fire,
              size: spec.iconSize,
              color: ui.warning,
            ),
            Text(
              '$current$suffix',
              maxLines: 1,
              softWrap: false,
              style: context.text(
                spec.textSize,
                weight: UiWeight.medium,
                color: ui.warning,
                leading: UiLeading.none,
                tabular: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _periodLabel(UiStreakPeriod period) {
    return switch (period) {
      UiStreakPeriod.daily => 'Day',
      UiStreakPeriod.weekly => 'Week',
      UiStreakPeriod.monthly => 'Month',
    };
  }
}

class _UiStreakSpec {
  const _UiStreakSpec({
    required this.textSize,
    required this.iconSize,
    required this.gap,
  });

  final UiTextSize textSize;
  final double iconSize;
  final double gap;

  static _UiStreakSpec of(UiStreakBadgeSize size, double width) {
    final wide = width >= UiBreakpoint.sm;
    return switch (size) {
      UiStreakBadgeSize.xs => const _UiStreakSpec(
        textSize: UiTextSize.s10,
        iconSize: UiIconSize.xs,
        gap: UiSpace.s0_5,
      ),
      UiStreakBadgeSize.sm => const _UiStreakSpec(
        textSize: UiTextSize.s11,
        iconSize: UiIconSize.compact,
        gap: UiSpace.s0_5,
      ),
      UiStreakBadgeSize.md => const _UiStreakSpec(
        textSize: UiTextSize.xs,
        iconSize: UiIconSize.sm,
        gap: UiSpace.s1,
      ),
      UiStreakBadgeSize.lg => _UiStreakSpec(
        textSize: wide ? UiTextSize.sm : UiTextSize.xs,
        iconSize: UiIconSize.md,
        gap: UiSpace.s1,
      ),
    };
  }
}
