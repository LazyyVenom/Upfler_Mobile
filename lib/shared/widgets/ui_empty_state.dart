import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_button.dart';

enum UiEmptyStateVariant { box, compact, hero }

class UiEmptyState extends StatelessWidget {
  const UiEmptyState({
    super.key,
    required this.message,
    this.detail,
    this.icon,
    this.iconColor,
    this.messageColor,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.variant = UiEmptyStateVariant.box,
  });

  final String message;
  final String? detail;
  final FaIconData? icon;
  final Color? iconColor;
  final Color? messageColor;
  final String? actionLabel;
  final FaIconData? actionIcon;
  final VoidCallback? onAction;
  final UiEmptyStateVariant variant;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final compact = variant == UiEmptyStateVariant.compact;
    final hero = variant == UiEmptyStateVariant.hero;
    final action = actionLabel != null && onAction != null
        ? UiButton(
            label: actionLabel,
            variant: hero ? UiButtonVariant.primary : UiButtonVariant.ghost,
            size: hero ? UiButtonSize.md : UiButtonSize.xs,
            leftIcon: actionIcon == null
                ? null
                : FaIcon(actionIcon, size: UiIconSize.sm),
            onPressed: onAction,
          )
        : null;

    final iconWidget = icon == null
        ? null
        : hero
        ? Container(
            width: UiSpace.s14,
            height: UiSpace.s14,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: UiRadius.brXl2,
              border: Border.all(color: ui.border, width: UiBorder.width),
            ),
            child: FaIcon(
              icon,
              size: UiIconSize.xl2,
              color: iconColor ?? ui.textMuted,
            ),
          )
        : FaIcon(icon, size: UiIconSize.md, color: iconColor ?? ui.textMuted);

    return Container(
      width: double.infinity,
      padding: switch (variant) {
        UiEmptyStateVariant.compact => const EdgeInsets.symmetric(
          vertical: UiSpace.s2,
        ),
        UiEmptyStateVariant.box => const EdgeInsets.all(UiSpace.s4),
        UiEmptyStateVariant.hero => const EdgeInsets.all(UiSpace.s10),
      },
      decoration: switch (variant) {
        UiEmptyStateVariant.compact => null,
        UiEmptyStateVariant.box => BoxDecoration(
          borderRadius: UiRadius.brXl,
          border: Border.all(color: ui.border, width: UiBorder.width),
        ),
        UiEmptyStateVariant.hero => BoxDecoration(
          color: ui.surfaceRaised,
          borderRadius: UiRadius.brXl2,
          border: Border.all(color: ui.border, width: UiBorder.width),
          boxShadow: UiShadow.xs,
        ),
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: hero ? UiSpace.s3 : UiSpace.s1_5,
        children: [
          ?iconWidget,
          Text(
            message,
            textAlign: TextAlign.center,
            style: hero
                ? context.text(
                    UiTextSize.base,
                    weight: UiWeight.semibold,
                    color: messageColor ?? ui.textHeading,
                  )
                : context.text(
                    UiTextSize.xs,
                    weight: compact ? UiWeight.normal : UiWeight.semibold,
                    color: messageColor ?? ui.textMuted,
                  ),
          ),
          if (detail != null)
            Text(
              detail!,
              textAlign: TextAlign.center,
              style: context.text(
                hero ? UiTextSize.sm : UiTextSize.s11,
                weight: UiWeight.medium,
                color: ui.textMuted,
              ),
            ),
          ?action,
        ],
      ),
    );
  }
}
