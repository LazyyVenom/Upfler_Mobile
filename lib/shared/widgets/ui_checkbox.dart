import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui_colors.dart';
import 'ui_pressable.dart';

enum UiCheckboxSize { xs, sm }

class UiCheckbox extends StatelessWidget {
  const UiCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.size = UiCheckboxSize.xs,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final UiCheckboxSize size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final dimension = size == UiCheckboxSize.xs ? 16.0 : 20.0;
    final radius = size == UiCheckboxSize.xs ? 6.0 : 8.0;
    final iconSize = size == UiCheckboxSize.xs ? 9.0 : 10.0;
    final enabled = onChanged != null;

    return Semantics(
      checked: value,
      enabled: enabled,
      label: semanticLabel,
      child: UiPressable(
        onTap: enabled ? () => onChanged!(!value) : null,
        builder: (context, pressed) {
          final border = value
              ? ui.accent
              : pressed
              ? ui.accent
              : ui.borderBold.withValues(alpha: 0.7);
          return AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: dimension,
            height: dimension,
            decoration: BoxDecoration(
              color: value ? ui.accent : ui.surface,
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(color: border),
              boxShadow: value
                  ? [
                      BoxShadow(
                        color: ui.scrim.withValues(alpha: 0.05),
                        offset: const Offset(0, 1),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: value
                ? FaIcon(
                    FontAwesomeIcons.check,
                    size: iconSize,
                    color: ui.accentContrast,
                  )
                : null,
          );
        },
      ),
    );
  }
}
