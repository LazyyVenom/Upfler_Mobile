import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_card.dart';
import 'ui_pressable.dart';

class UiListRow extends StatelessWidget {
  const UiListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.destructive = false,
    this.variant = UiCardVariant.standard,
    this.size = UiCardSize.sm,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;
  final UiCardVariant variant;
  final UiCardSize size;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      variant: variant,
      size: size,
      onTap: onTap,
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: UiSpace.s2_5),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text(
                    UiTextSize.xs,
                    weight: UiWeight.semibold,
                    color: destructive ? ui.danger : ui.text,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text(UiTextSize.s11, color: ui.textMuted),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: UiSpace.s2),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class UiMenuRow extends StatelessWidget {
  const UiMenuRow({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.destructive = false,
  });

  final String label;
  final FaIconData? icon;
  final VoidCallback? onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final enabled = onTap != null;
    final tone = destructive ? ui.danger : ui.text;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) {
          final background = destructive
              ? ui.danger.withValues(alpha: pressed ? 0.1 : 0)
              : ui.hover.withValues(alpha: pressed ? 1 : 0);
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s2_5,
              vertical: UiSpace.s1_5,
            ),
            decoration: BoxDecoration(
              color: background,
              borderRadius: UiRadius.brLg,
            ),
            child: Row(
              spacing: UiSpace.s2,
              children: [
                if (icon != null)
                  FaIcon(
                    icon,
                    size: 11,
                    color: destructive ? tone : ui.textMuted,
                  ),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text(
                      UiTextSize.xs,
                      weight: UiWeight.medium,
                      color: enabled ? tone : ui.textFaded,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
