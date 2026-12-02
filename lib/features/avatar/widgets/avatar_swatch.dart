import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

final class AvatarSwatch extends StatelessWidget {
  const AvatarSwatch({
    required this.color,
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final Color color;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: UiPressable(
          onTap: onTap,
          builder: (context, pressed) => Container(
            width: UiSpace.s8,
            height: UiSpace.s8,
            padding: const EdgeInsets.all(UiSpace.s0_5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? ui.bold : ui.surface.withValues(alpha: 0),
                width: UiBorder.thick,
              ),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: ui.border),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
