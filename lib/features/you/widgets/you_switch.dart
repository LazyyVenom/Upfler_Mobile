import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class YouSwitch extends StatelessWidget {
  const YouSwitch({super.key, required this.value, this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Semantics(
      toggled: value,
      enabled: onChanged != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 36,
          height: 20,
          padding: const EdgeInsets.all(2),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          decoration: BoxDecoration(
            color: value ? ui.accent : ui.surfaceOverlay,
            borderRadius: BorderRadius.circular(10),
            border: value ? null : Border.all(color: ui.border),
          ),
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: ui.surface,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
