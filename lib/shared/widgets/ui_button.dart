import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';

enum UiButtonVariant {
  primary,
  dark,
  outline,
  secondary,
  accent,
  ghost,
  danger,
  success,
}

enum UiButtonSize { xs, sm, md, lg }

enum UiButtonShape { rounded, pill }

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
    this.foregroundColor,
    this.backgroundColor,
    this.tint,
    this.shape = UiButtonShape.rounded,
    this.minWidth = 0,
    this.weight,
    this.radius,
    this.textSize,
  }) : assert(
         !iconOnly || semanticLabel != null,
         'iconOnly needs a semanticLabel',
       );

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
  final Color? foregroundColor;
  final Color? backgroundColor;
  final Color? tint;
  final UiButtonShape shape;
  final double minWidth;
  final UiWeight? weight;
  final double? radius;
  final UiTextSize? textSize;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiButtonSpec.of(
      size,
      shape,
    ).overridden(weight: weight, radius: radius, textSize: textSize);
    final enabled = onPressed != null && !loading;
    final shownLabel = loading ? (loadingLabel ?? label) : label;

    final button = UiPressable(
      onTap: enabled ? onPressed : null,
      builder: (context, pressed) {
        final colors = _filled(
          _tinted(_UiButtonColors.of(ui, variant, pressed, foregroundColor)),
          pressed,
        );
        final content = _buildContent(
          context,
          spec: spec,
          colors: colors,
          shownLabel: shownLabel,
        );
        final body = AnimatedContainer(
          duration: UiMotion.fast,
          curve: UiMotion.curve,
          alignment: fullWidth ? Alignment.center : null,
          padding: iconOnly
              ? EdgeInsets.all(spec.iconOnlyPadding)
              : EdgeInsets.symmetric(
                  horizontal: spec.paddingX,
                  vertical: spec.paddingY,
                ),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: BorderRadius.circular(spec.radius),
            border: Border.all(color: colors.border ?? Colors.transparent),
          ),
          child: content,
        );
        return AnimatedScale(
          scale: pressed ? (shape == UiButtonShape.pill ? 0.96 : 0.98) : 1,
          duration: UiMotion.fast,
          curve: UiMotion.curve,
          child: body,
        );
      },
    );

    const ringInset = UiBorder.thick + UiBorder.width;
    final ringed = Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        button,
        if (active)
          Positioned(
            left: -ringInset,
            top: -ringInset,
            right: -ringInset,
            bottom: -ringInset,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: ui.accent, width: UiBorder.thick),
                  borderRadius: BorderRadius.circular(spec.radius + ringInset),
                ),
              ),
            ),
          ),
      ],
    );

    final hitArea = iconOnly
        ? ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: UiSpace.s8,
              minHeight: UiSpace.s8,
            ),
            child: Center(widthFactor: 1, heightFactor: 1, child: ringed),
          )
        : ringed;

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel ?? label,
      child: SizedBox(
        width: fullWidth ? double.infinity : null,
        child: Opacity(opacity: enabled ? 1 : 0.5, child: hitArea),
      ),
    );
  }

  _UiButtonColors _filled(_UiButtonColors colors, bool pressed) {
    final color = backgroundColor;
    if (color == null) return colors;
    return _UiButtonColors(
      background: pressed ? color.withValues(alpha: 0.9) : color,
      foreground: colors.foreground,
    );
  }

  _UiButtonColors _tinted(_UiButtonColors colors) {
    final color = tint;
    if (color == null) return colors;
    return _UiButtonColors(
      background: color.withValues(alpha: 0.15),
      foreground: color,
      border: color.withValues(alpha: 0.3),
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required _UiButtonSpec spec,
    required _UiButtonColors colors,
    required String? shownLabel,
  }) {
    final foreground = colors.foreground;
    final textStyle = context.text(
      spec.textSize,
      weight: spec.weight,
      color: foreground,
    );

    final parts = <Widget>[];
    if (loading) {
      parts.add(
        SizedBox.square(
          dimension: UiIconSize.md,
          child: CircularProgressIndicator(
            strokeWidth: UiBorder.thick,
            color: foreground,
          ),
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

    return _CenterWhenTight(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: math.max(
            0,
            minWidth - spec.paddingX * 2 - UiBorder.width * 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: _spaced(parts, spec.gap),
        ),
      ),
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

class UiIconButton extends StatelessWidget {
  const UiIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    this.onPressed,
    this.variant = UiButtonVariant.primary,
    this.size = UiButtonSize.md,
    this.loading = false,
    this.active = false,
  });

  final Widget icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final UiButtonVariant variant;
  final UiButtonSize size;
  final bool loading;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return UiButton(
      leftIcon: icon,
      iconOnly: true,
      semanticLabel: semanticLabel,
      onPressed: onPressed,
      variant: variant,
      size: size,
      loading: loading,
      active: active,
    );
  }
}

class _UiButtonSpec {
  const _UiButtonSpec({
    required this.paddingX,
    required this.paddingY,
    required this.iconOnlyPadding,
    required this.textSize,
    required this.radius,
    required this.gap,
    this.weight = UiWeight.semibold,
  });

  final double paddingX;
  final double paddingY;
  final double iconOnlyPadding;
  final UiTextSize textSize;
  final double radius;
  final double gap;
  final UiWeight weight;

  _UiButtonSpec overridden({
    UiWeight? weight,
    double? radius,
    UiTextSize? textSize,
  }) {
    return _UiButtonSpec(
      paddingX: paddingX,
      paddingY: paddingY,
      iconOnlyPadding: iconOnlyPadding,
      textSize: textSize ?? this.textSize,
      radius: radius ?? this.radius,
      gap: gap,
      weight: weight ?? this.weight,
    );
  }

  static _UiButtonSpec of(UiButtonSize size, UiButtonShape shape) {
    if (shape == UiButtonShape.pill && size == UiButtonSize.sm) {
      return const _UiButtonSpec(
        paddingX: UiSpace.s5,
        paddingY: UiSpace.s3_5,
        iconOnlyPadding: UiSpace.s2_5,
        textSize: UiTextSize.xs,
        radius: UiRadius.full,
        gap: UiSpace.s2_5,
      );
    }
    if (shape == UiButtonShape.pill) {
      return const _UiButtonSpec(
        paddingX: UiSpace.s10,
        paddingY: UiSpace.s3_5,
        iconOnlyPadding: UiSpace.s2_5,
        textSize: UiTextSize.sm,
        radius: UiRadius.full,
        gap: UiSpace.s2_5,
        weight: UiWeight.bold,
      );
    }
    return switch (size) {
      UiButtonSize.xs => const _UiButtonSpec(
        paddingX: UiSpace.s2_5,
        paddingY: UiSpace.s1,
        iconOnlyPadding: UiSpace.s1_5,
        textSize: UiTextSize.xs,
        radius: UiRadius.lg,
        gap: UiSpace.s1_5,
      ),
      UiButtonSize.sm => const _UiButtonSpec(
        paddingX: UiSpace.s3_5,
        paddingY: UiSpace.s1_5,
        iconOnlyPadding: UiSpace.s2,
        textSize: UiTextSize.xs,
        radius: UiRadius.xl,
        gap: UiSpace.s1_5,
      ),
      UiButtonSize.md => const _UiButtonSpec(
        paddingX: UiSpace.s4,
        paddingY: UiSpace.s2,
        iconOnlyPadding: UiSpace.s2_5,
        textSize: UiTextSize.sm,
        radius: UiRadius.xl,
        gap: UiSpace.s2,
      ),
      UiButtonSize.lg => const _UiButtonSpec(
        paddingX: UiSpace.s5,
        paddingY: UiSpace.s2_5,
        iconOnlyPadding: UiSpace.s3,
        textSize: UiTextSize.base,
        radius: UiRadius.xl2,
        gap: UiSpace.s2_5,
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
    Color? foregroundOverride,
  ) {
    final colors = switch (variant) {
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
      UiButtonVariant.success => _UiButtonColors(
        background: pressed ? ui.success.withValues(alpha: 0.9) : ui.success,
        foreground: ui.textInverse,
      ),
    };
    return foregroundOverride == null
        ? colors
        : _UiButtonColors(
            background: colors.background,
            foreground: foregroundOverride,
            border: colors.border,
          );
  }
}

class _CenterWhenTight extends SingleChildRenderObjectWidget {
  const _CenterWhenTight({required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderCenterWhenTight();
  }
}

class _RenderCenterWhenTight extends RenderShiftedBox {
  _RenderCenterWhenTight() : super(null);

  @override
  void performLayout() {
    final child = this.child!;
    child.layout(constraints.loosen(), parentUsesSize: true);
    final fillWidth = constraints.hasTightWidth && constraints.hasBoundedWidth;
    size = constraints.constrain(
      Size(
        fillWidth ? constraints.maxWidth : child.size.width,
        child.size.height,
      ),
    );
    (child.parentData! as BoxParentData).offset = Offset(
      (size.width - child.size.width) / 2,
      0,
    );
  }
}
