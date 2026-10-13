import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';
import 'ui_text_style.dart';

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
  });

  final String label;
  final UiBadgeVariant variant;
  final UiBadgeSize size;
  final bool pill;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiBadgeSpec.of(size);
    final colors = _UiBadgeColors.of(ui, variant);
    final textStyle = uiTextStyle(
      context,
      fontSize: spec.fontSize,
      lineHeight: spec.fontSize,
      color: colors.foreground,
      fontWeight: colors.fontWeight ?? spec.fontWeight,
      letterSpacing: spec.letterSpacing,
    );

    return Container(
      height: spec.height,
      padding: EdgeInsets.symmetric(horizontal: spec.paddingX),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(pill ? 999 : spec.radius),
        border: colors.border == null
            ? null
            : Border.all(color: colors.border!),
        boxShadow: [
          BoxShadow(
            color: ui.scrim.withValues(alpha: 0.05),
            offset: const Offset(0, 1),
          ),
        ],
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
          Text(label, style: textStyle, maxLines: 1, softWrap: false),
        ],
      ),
    );
  }
}

class _UiBadgeSpec {
  const _UiBadgeSpec({
    required this.height,
    required this.paddingX,
    required this.fontSize,
    required this.fontWeight,
    required this.letterSpacing,
    required this.gap,
    required this.radius,
  });

  final double height;
  final double paddingX;
  final double fontSize;
  final FontWeight fontWeight;
  final double? letterSpacing;
  final double gap;
  final double radius;

  static _UiBadgeSpec of(UiBadgeSize size) {
    return switch (size) {
      UiBadgeSize.xs => const _UiBadgeSpec(
        height: 20,
        paddingX: 8,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.25,
        gap: 6,
        radius: 6,
      ),
      UiBadgeSize.sm => const _UiBadgeSpec(
        height: 24,
        paddingX: 10,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.275,
        gap: 6,
        radius: 6,
      ),
      UiBadgeSize.md => const _UiBadgeSpec(
        height: 28,
        paddingX: 12,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: null,
        gap: 8,
        radius: 8,
      ),
    };
  }
}

class _UiBadgeColors {
  const _UiBadgeColors({
    required this.background,
    required this.foreground,
    this.border,
    this.fontWeight,
  });

  final Color background;
  final Color foreground;
  final Color? border;
  final FontWeight? fontWeight;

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
        fontWeight: FontWeight.w500,
      ),
      UiBadgeVariant.accent => _UiBadgeColors(
        background: ui.accent,
        foreground: ui.accentContrast,
        fontWeight: FontWeight.w600,
      ),
      UiBadgeVariant.bold => _UiBadgeColors(
        background: ui.bold,
        foreground: ui.textInverse,
        fontWeight: FontWeight.w600,
      ),
    };
  }
}
