import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';
import 'ui_pressable.dart';
import 'ui_text_style.dart';

enum UiButtonVariant {
  primary,
  dark,
  outline,
  secondary,
  accent,
  ghost,
  danger,
}

enum UiButtonSize { xs, sm, md, lg }

class UiButton extends StatelessWidget {
  const UiButton({
    super.key,
    this.label,
    this.onPressed,
    this.variant = UiButtonVariant.primary,
    this.size = UiButtonSize.md,
    this.leftIcon,
    this.rightIcon,
    this.iconOnly = false,
    this.loading = false,
    this.loadingLabel,
    this.active = false,
    this.fullWidth = false,
    this.semanticLabel,
  });

  final String? label;
  final VoidCallback? onPressed;
  final UiButtonVariant variant;
  final UiButtonSize size;
  final Widget? leftIcon;
  final Widget? rightIcon;
  final bool iconOnly;
  final bool loading;
  final String? loadingLabel;
  final bool active;
  final bool fullWidth;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiButtonSpec.of(size);
    final enabled = onPressed != null && !loading;
    final shownLabel = loading ? (loadingLabel ?? label) : label;

    final button = UiPressable(
      onTap: enabled ? onPressed : null,
      builder: (context, pressed) {
        final colors = _UiButtonColors.of(ui, variant, pressed);
        final content = _buildContent(
          context,
          spec: spec,
          colors: colors,
          shownLabel: shownLabel,
        );
        final body = AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: iconOnly
              ? EdgeInsets.all(spec.iconOnlyPadding)
              : EdgeInsets.symmetric(
                  horizontal: spec.paddingX,
                  vertical: spec.paddingY,
                ),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: BorderRadius.circular(spec.radius),
            border: colors.border == null
                ? null
                : Border.all(color: colors.border!),
          ),
          child: content,
        );
        return AnimatedScale(
          scale: pressed ? 0.98 : 1,
          duration: const Duration(milliseconds: 150),
          child: body,
        );
      },
    );

    final ringed = Stack(
      clipBehavior: Clip.none,
      children: [
        button,
        if (active)
          Positioned(
            left: -3,
            top: -3,
            right: -3,
            bottom: -3,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: ui.accent, width: 2),
                  borderRadius: BorderRadius.circular(spec.radius + 3),
                ),
              ),
            ),
          ),
      ],
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel ?? label,
      child: SizedBox(
        width: fullWidth ? double.infinity : null,
        child: Opacity(opacity: enabled ? 1 : 0.5, child: ringed),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required _UiButtonSpec spec,
    required _UiButtonColors colors,
    required String? shownLabel,
  }) {
    final foreground = colors.foreground;
    final textStyle = uiTextStyle(
      context,
      fontSize: spec.fontSize,
      lineHeight: spec.lineHeight,
      color: foreground,
      fontWeight: FontWeight.w600,
    );

    final parts = <Widget>[];
    if (loading) {
      parts.add(
        SizedBox.square(
          dimension: 14,
          child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
        ),
      );
      if (shownLabel != null) {
        parts.add(Text(shownLabel, style: textStyle, maxLines: 1));
      }
    } else {
      if (leftIcon != null) {
        parts.add(_icon(leftIcon!, foreground));
      }
      if (!iconOnly && shownLabel != null) {
        parts.add(
          Text(shownLabel, style: textStyle, maxLines: 1, softWrap: false),
        );
      }
      if (rightIcon != null) {
        parts.add(_icon(rightIcon!, foreground));
      }
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: _spaced(parts, spec.gap),
    );
  }

  Widget _icon(Widget icon, Color color) {
    return IconTheme(
      data: IconThemeData(color: color),
      child: icon,
    );
  }

  static List<Widget> _spaced(List<Widget> parts, double gap) {
    final out = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      if (i > 0) {
        out.add(SizedBox(width: gap));
      }
      out.add(parts[i]);
    }
    return out;
  }
}

class _UiButtonSpec {
  const _UiButtonSpec({
    required this.paddingX,
    required this.paddingY,
    required this.iconOnlyPadding,
    required this.fontSize,
    required this.lineHeight,
    required this.radius,
    required this.gap,
  });

  final double paddingX;
  final double paddingY;
  final double iconOnlyPadding;
  final double fontSize;
  final double lineHeight;
  final double radius;
  final double gap;

  static _UiButtonSpec of(UiButtonSize size) {
    return switch (size) {
      UiButtonSize.xs => const _UiButtonSpec(
        paddingX: 10,
        paddingY: 4,
        iconOnlyPadding: 6,
        fontSize: 12,
        lineHeight: 16,
        radius: 8,
        gap: 6,
      ),
      UiButtonSize.sm => const _UiButtonSpec(
        paddingX: 14,
        paddingY: 6,
        iconOnlyPadding: 8,
        fontSize: 12,
        lineHeight: 16,
        radius: 12,
        gap: 6,
      ),
      UiButtonSize.md => const _UiButtonSpec(
        paddingX: 16,
        paddingY: 8,
        iconOnlyPadding: 10,
        fontSize: 14,
        lineHeight: 20,
        radius: 12,
        gap: 8,
      ),
      UiButtonSize.lg => const _UiButtonSpec(
        paddingX: 20,
        paddingY: 10,
        iconOnlyPadding: 12,
        fontSize: 16,
        lineHeight: 24,
        radius: 16,
        gap: 10,
      ),
    };
  }
}

class _UiButtonColors {
  const _UiButtonColors({
    required this.background,
    required this.foreground,
    this.border,
  });

  final Color background;
  final Color foreground;
  final Color? border;

  static _UiButtonColors of(
    UiColors ui,
    UiButtonVariant variant,
    bool pressed,
  ) {
    return switch (variant) {
      UiButtonVariant.primary || UiButtonVariant.dark => _UiButtonColors(
        background: pressed ? ui.bold.withValues(alpha: 0.9) : ui.bold,
        foreground: ui.textInverse,
      ),
      UiButtonVariant.outline || UiButtonVariant.secondary => _UiButtonColors(
        background: pressed ? ui.hover : ui.surface,
        foreground: ui.text,
        border: pressed ? ui.borderBold : ui.border,
      ),
      UiButtonVariant.accent => _UiButtonColors(
        background: pressed ? ui.accentHover : ui.accent,
        foreground: ui.accentContrast,
      ),
      UiButtonVariant.ghost => _UiButtonColors(
        background: pressed ? ui.hover : ui.surface.withValues(alpha: 0),
        foreground: pressed ? ui.text : ui.textMuted,
      ),
      UiButtonVariant.danger => _UiButtonColors(
        background: pressed ? ui.danger.withValues(alpha: 0.9) : ui.danger,
        foreground: ui.dangerContrast,
      ),
    };
  }
}
