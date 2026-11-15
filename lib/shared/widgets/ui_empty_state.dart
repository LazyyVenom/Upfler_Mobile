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
    this.description,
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
  final String? description;
  final FaIconData? icon;
  final Color? iconColor;
  final Color? messageColor;
  final String? actionLabel;
  final FaIconData? actionIcon;
  final VoidCallback? onAction;
  final UiEmptyStateVariant variant;

  String? get _secondary => description ?? detail;

  @override
  Widget build(BuildContext context) {
    if (variant == UiEmptyStateVariant.compact) return _compact(context);
    final ui = context.ui;
    final hero = variant == UiEmptyStateVariant.hero;
    final tint = iconColor ?? ui.accent;
    final badgeSize = hero ? UiSpace.s16 : UiSpace.s14;
    final secondary = _secondary;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: UiSpace.s6,
        vertical: hero ? UiSpace.s10 : UiSpace.s8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Container(
              width: badgeSize,
              height: badgeSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: FaIcon(
                icon,
                size: hero ? UiIconSize.xl2 : UiIconSize.xl,
                color: tint,
              ),
            ),
            const SizedBox(height: UiSpace.s4),
          ],
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.text(
              hero ? UiTextSize.base : UiTextSize.sm,
              weight: UiWeight.semibold,
              color: messageColor ?? ui.textHeading,
            ),
          ),
          if (secondary != null) ...[
            const SizedBox(height: UiSpace.s1),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Text(
                secondary,
                textAlign: TextAlign.center,
                style: context.text(UiTextSize.sm, color: ui.textMuted),
              ),
            ),
          ],
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: UiSpace.s5),
            UiButton(
              label: actionLabel,
              variant: UiButtonVariant.primary,
              size: hero ? UiButtonSize.md : UiButtonSize.sm,
              leftIcon: actionIcon == null
                  ? null
                  : FaIcon(actionIcon, size: UiIconSize.sm),
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }

  Widget _compact(BuildContext context) {
    final ui = context.ui;
    final secondary = _secondary;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: UiSpace.s2),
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
              color: messageColor ?? ui.textMuted,
            ),
          ),
          if (secondary != null)
            Text(
              secondary,
              textAlign: TextAlign.center,
              style: context.text(UiTextSize.s11, color: ui.textFaded),
            ),
          if (actionLabel != null && onAction != null)
            UiButton(
              label: actionLabel,
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              leftIcon: actionIcon == null
                  ? null
                  : FaIcon(actionIcon, size: UiIconSize.sm),
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
