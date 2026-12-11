import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';

enum UiChipShape { pill, rounded }

class UiChip extends StatelessWidget {
  const UiChip({
    super.key,
    required this.label,
    this.leadingIcon,
    this.selected = false,
    this.onTap,
    this.disabled = false,
    this.shape = UiChipShape.pill,
    this.onRemove,
    this.removeLabel = 'Remove',
  });

  final String label;
  final Widget? leadingIcon;
  final bool selected;
  final VoidCallback? onTap;
  final bool disabled;
  final UiChipShape shape;
  final VoidCallback? onRemove;
  final String removeLabel;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final enabled = !disabled && onTap != null;
    final rounded = shape == UiChipShape.rounded;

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
              overflow: TextOverflow.ellipsis,
            );
            final icon = leadingIcon;
            return AnimatedContainer(
              duration: UiMotion.fast,
              curve: UiMotion.curve,
              padding: EdgeInsets.symmetric(
                horizontal: UiSpace.s3,
                vertical: rounded ? UiSpace.s1_5 : UiSpace.s2,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? ui.accent
                    : pressed
                    ? ui.hover
                    : ui.surface,
                borderRadius: rounded ? UiRadius.brLg : UiRadius.brFull,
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
                  Flexible(child: text),
                  if (onRemove != null)
                    Semantics(
                      button: true,
                      label: removeLabel,
                      child: UiPressable(
                        onTap: disabled ? null : onRemove,
                        builder: (context, removePressed) => Padding(
                          padding: const EdgeInsets.all(UiSpace.s2_5),
                          child: FaIcon(
                            FontAwesomeIcons.xmark,
                            size: UiIconSize.sm,
                            color: removePressed ? ui.text : foreground,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
