import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_button.dart';

enum UiEmptyStateVariant { box, compact }

class UiEmptyState extends StatelessWidget {
  const UiEmptyState({
    super.key,
    required this.message,
    this.detail,
    this.icon,
    this.iconColor,
    this.messageColor,
    this.actionLabel,
    this.onAction,
    this.variant = UiEmptyStateVariant.box,
  });

  final String message;
  final String? detail;
  final FaIconData? icon;
  final Color? iconColor;
  final Color? messageColor;
  final String? actionLabel;
  final VoidCallback? onAction;
  final UiEmptyStateVariant variant;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final compact = variant == UiEmptyStateVariant.compact;
    final action = actionLabel != null && onAction != null
        ? UiButton(
            label: actionLabel,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            onPressed: onAction,
          )
        : null;

    return Container(
      width: double.infinity,
      padding: compact
          ? const EdgeInsets.symmetric(vertical: UiSpace.s2)
          : const EdgeInsets.all(UiSpace.s4),
      decoration: compact
          ? null
          : BoxDecoration(
              borderRadius: UiRadius.brXl,
              border: Border.all(color: ui.border, width: UiBorder.width),
            ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: UiSpace.s1_5,
        children: [
          if (icon != null)
            FaIcon(icon, size: UiIconSize.md, color: iconColor ?? ui.textMuted),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.text(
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
                UiTextSize.s11,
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
