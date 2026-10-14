import 'package:flutter/material.dart';

import '../theme/ui.dart';

enum UiBadgeVariant {
  neutral,
  accent,
  accentSubtle,
  success,
  warning,
  danger,
  info,
  bold,
}

enum UiBadgeSize { xs, sm, md }

class UiBadge extends StatelessWidget {
  const UiBadge({
    super.key,
    required this.label,
    this.variant = UiBadgeVariant.neutral,
    this.size = UiBadgeSize.sm,
    this.pill = false,
    this.icon,
    this.tabular = false,
  });

  final String label;
  final UiBadgeVariant variant;
  final UiBadgeSize size;
  final bool pill;
  final Widget? icon;
  final bool tabular;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiBadgeSpec.of(size);
    final colors = _UiBadgeColors.of(ui, variant);

    return Container(
      height: spec.height,
      padding: EdgeInsets.symmetric(horizontal: spec.paddingX),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: pill
            ? UiRadius.brFull
            : BorderRadius.circular(spec.radius),
        border: colors.border == null
            ? null
            : Border.all(color: colors.border!, width: UiBorder.width),
        boxShadow: UiShadow.xs2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Opacity(
              opacity: 0.9,
              child: IconTheme(
                data: IconThemeData(color: colors.foreground),
                child: icon!,
              ),
            ),
            SizedBox(width: spec.gap),
          ],
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: context.text(
              spec.textSize,
              weight: colors.weight ?? spec.weight,
              color: colors.foreground,
              leading: UiLeading.none,
              tracking: spec.tracking,
              tabular: tabular,
            ),
          ),
        ],
      ),
    );
  }
}

class _UiBadgeSpec {
  const _UiBadgeSpec({
    required this.height,
    required this.paddingX,
    required this.textSize,
    required this.weight,
    required this.tracking,
    required this.gap,
    required this.radius,
  });

  final double height;
  final double paddingX;
  final UiTextSize textSize;
  final UiWeight weight;
  final UiTracking tracking;
  final double gap;
  final double radius;

  static _UiBadgeSpec of(UiBadgeSize size) {
    return switch (size) {
      UiBadgeSize.xs => const _UiBadgeSpec(
        height: 20,
        paddingX: UiSpace.s2,
        textSize: UiTextSize.s10,
        weight: UiWeight.medium,
        tracking: UiTracking.tight,
        gap: UiSpace.s1_5,
        radius: UiRadius.md,
      ),
      UiBadgeSize.sm => const _UiBadgeSpec(
        height: 24,
        paddingX: UiSpace.s2_5,
        textSize: UiTextSize.s11,
        weight: UiWeight.medium,
        tracking: UiTracking.tight,
        gap: UiSpace.s1_5,
        radius: UiRadius.md,
      ),
      UiBadgeSize.md => const _UiBadgeSpec(
        height: 28,
        paddingX: UiSpace.s3,
        textSize: UiTextSize.xs,
        weight: UiWeight.semibold,
        tracking: UiTracking.normal,
        gap: UiSpace.s2,
        radius: UiRadius.lg,
      ),
    };
  }
}

class _UiBadgeColors {
  const _UiBadgeColors({
    required this.background,
    required this.foreground,
    this.border,
    this.weight,
  });

  final Color background;
  final Color foreground;
  final Color? border;
  final UiWeight? weight;

  static _UiBadgeColors of(UiColors ui, UiBadgeVariant variant) {
    final quietBackground = ui.surfaceOverlay.withValues(alpha: 0.85);
    final quietBorder = ui.border.withValues(alpha: 0.8);
    return switch (variant) {
      UiBadgeVariant.neutral ||
      UiBadgeVariant.success ||
      UiBadgeVariant.warning ||
      UiBadgeVariant.danger ||
      UiBadgeVariant.info => _UiBadgeColors(
        background: quietBackground,
        foreground: ui.textSecondary,
        border: quietBorder,
      ),
      UiBadgeVariant.accentSubtle => _UiBadgeColors(
        background: quietBackground,
        foreground: ui.text,
        border: quietBorder,
        weight: UiWeight.medium,
      ),
      UiBadgeVariant.accent => _UiBadgeColors(
        background: ui.accent,
        foreground: ui.accentContrast,
        weight: UiWeight.semibold,
      ),
      UiBadgeVariant.bold => _UiBadgeColors(
        background: ui.bold,
        foreground: ui.textInverse,
        weight: UiWeight.semibold,
      ),
    };
  }
}
