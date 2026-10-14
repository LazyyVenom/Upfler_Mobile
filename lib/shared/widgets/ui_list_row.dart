import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_card.dart';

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
