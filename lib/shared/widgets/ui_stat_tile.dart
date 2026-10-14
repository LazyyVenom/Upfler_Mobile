import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';

enum UiStatTileTone { surface, raised, inset }

enum UiStatTileAlign { start, center }

enum UiStatTileLayout { inline, iconAbove }

class UiStatTile extends StatelessWidget {
  const UiStatTile({
    super.key,
    required this.label,
    required this.value,
    this.subLabel,
    this.icon,
    this.iconColor,
    this.iconBox = false,
    this.leading,
    this.valueColor,
    this.valueSize = UiTextSize.base,
    this.labelSize = UiTextSize.s11,
    this.tone = UiStatTileTone.surface,
    this.align = UiStatTileAlign.start,
    this.layout = UiStatTileLayout.inline,
    this.subLabelSize = UiTextSize.s11,
    this.padding = const EdgeInsets.all(UiSpace.s3),
    this.spacing = UiSpace.s0_5,
  });

  final String label;
  final String value;
  final String? subLabel;
  final FaIconData? icon;
  final Color? iconColor;
  final bool iconBox;
  final Widget? leading;
  final Color? valueColor;
  final UiTextSize valueSize;
  final UiTextSize labelSize;
  final UiStatTileTone tone;
  final UiStatTileAlign align;
  final UiStatTileLayout layout;
  final UiTextSize subLabelSize;
  final EdgeInsetsGeometry padding;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final centered = align == UiStatTileAlign.center;
    final textAlign = centered ? TextAlign.center : TextAlign.start;
    final crossAxis = centered
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final tint = iconColor ?? ui.textMuted;

    final labelStyle = context.text(
      labelSize,
      weight: UiWeight.medium,
      color: ui.textMuted,
    );
    final labelText = Text(
      label,
      textAlign: textAlign,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: labelStyle,
    );

    final iconAbove = icon != null && layout == UiStatTileLayout.iconAbove;
    final iconWidget = icon == null
        ? null
        : iconBox
        ? _IconBox(icon: icon!, color: tint)
        : FaIcon(
            icon!,
            size: iconAbove ? UiIconSize.md : UiIconSize.xs,
            color: tint,
          );
    final labelRow = icon == null || iconAbove
        ? labelText
        : Row(
            mainAxisSize: MainAxisSize.min,
            spacing: iconBox ? UiSpace.s2 : UiSpace.s1_5,
            children: [
              iconWidget!,
              Flexible(child: labelText),
            ],
          );

    final body = Column(
      crossAxisAlignment: crossAxis,
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: [
        if (iconAbove) iconWidget!,
        labelRow,
        Text(
          value,
          textAlign: textAlign,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text(
            valueSize,
            weight: UiWeight.bold,
            color: valueColor ?? ui.text,
            leading: UiLeading.none,
            tabular: true,
          ),
        ),
        if (subLabel != null)
          Text(
            subLabel!,
            textAlign: textAlign,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text(subLabelSize, color: ui.textFaded),
          ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: _background(ui),
        borderRadius: UiRadius.brXl,
        border: tone == UiStatTileTone.inset
            ? null
            : Border.all(color: ui.border, width: UiBorder.width),
      ),
      child: leading == null
          ? body
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                leading!,
                const SizedBox(width: UiSpace.s2_5),
                Expanded(child: body),
              ],
            ),
    );
  }

  Color _background(UiColors ui) {
    return switch (tone) {
      UiStatTileTone.surface => ui.surface,
      UiStatTileTone.raised => ui.surfaceRaised,
      UiStatTileTone.inset => ui.surfaceInset,
    };
  }
}

const double _iconBoxSize = 28;

class _IconBox extends StatelessWidget {
  const _IconBox({required this.icon, required this.color});

  final FaIconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _iconBoxSize,
      height: _iconBoxSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: UiRadius.brLg,
        border: Border.all(
          color: color.withValues(alpha: 0.25),
          width: UiBorder.width,
        ),
      ),
      child: FaIcon(icon, size: UiIconSize.sm, color: color),
    );
  }
}
