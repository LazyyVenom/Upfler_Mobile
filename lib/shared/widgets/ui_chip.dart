import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';

class UiChip extends StatelessWidget {
  const UiChip({
    super.key,
    required this.label,
    this.leadingIcon,
    this.selected = false,
    this.onTap,
    this.disabled = false,
  });

  final String label;
  final Widget? leadingIcon;
  final bool selected;
  final VoidCallback? onTap;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final enabled = !disabled && onTap != null;

    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      child: Opacity(
        opacity: disabled ? 0.5 : 1,
        child: UiPressable(
          onTap: enabled ? onTap : null,
          builder: (context, pressed) {
            final foreground = selected ? ui.accentContrast : ui.textMuted;
            final text = Text(
              label,
              style: context.text(
                UiTextSize.s11,
                weight: UiWeight.semibold,
                color: foreground,
              ),
              maxLines: 1,
              softWrap: false,
            );
            final icon = leadingIcon;
            return AnimatedContainer(
              duration: UiMotion.fast,
              curve: UiMotion.curve,
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s3,
                vertical: UiSpace.s2,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? ui.accent
                    : pressed
                    ? ui.hover
                    : ui.surface,
                borderRadius: UiRadius.brFull,
                border: selected ? null : Border.all(color: ui.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: UiSpace.s1_5,
                children: [
                  if (icon != null)
                    IconTheme(
                      data: IconThemeData(color: foreground),
                      child: icon,
                    ),
                  text,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
