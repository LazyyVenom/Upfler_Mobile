import 'package:flutter/material.dart';

import '../theme/ui.dart';

const double _trackWidth = 36;
const double _trackHeight = 20;
const double _knobSize = 16;

class UiSwitch extends StatelessWidget {
  const UiSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final enabled = onChanged != null;

    final track = AnimatedContainer(
      duration: UiMotion.fast,
      curve: UiMotion.curve,
      width: _trackWidth,
      height: _trackHeight,
      padding: const EdgeInsets.all(UiSpace.s0_5),
      alignment: value ? Alignment.centerRight : Alignment.centerLeft,
      decoration: BoxDecoration(
        color: value ? ui.accent : ui.surfaceOverlay,
        borderRadius: UiRadius.brFull,
        border: value ? null : Border.all(color: ui.border),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface,
          shape: BoxShape.circle,
          boxShadow: UiShadow.xs2,
        ),
        child: const SizedBox.square(dimension: _knobSize),
      ),
    );

    return Semantics(
      toggled: value,
      enabled: enabled,
      label: semanticLabel,
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? () => onChanged!(!value) : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: UiSpace.s1_5),
            child: track,
          ),
        ),
      ),
    );
  }
}
