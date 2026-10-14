import 'package:flutter/material.dart';

import '../theme/ui.dart';

enum UiSwitchSize { md, sm }

class UiSwitch extends StatelessWidget {
  const UiSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.size = UiSwitchSize.md,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final UiSwitchSize size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiSwitchSpec.of(size);
    final enabled = onChanged != null;

    final track = AnimatedContainer(
      duration: UiMotion.fast,
      curve: UiMotion.curve,
      width: spec.width,
      height: spec.height,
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
        child: SizedBox.square(dimension: spec.knob),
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
            padding: EdgeInsets.symmetric(vertical: spec.hitInset),
            child: track,
          ),
        ),
      ),
    );
  }
}

class _UiSwitchSpec {
  const _UiSwitchSpec({
    required this.width,
    required this.height,
    required this.knob,
    required this.hitInset,
  });

  final double width;
  final double height;
  final double knob;
  final double hitInset;

  static _UiSwitchSpec of(UiSwitchSize size) {
    return switch (size) {
      UiSwitchSize.md => const _UiSwitchSpec(
        width: 36,
        height: 20,
        knob: 16,
        hitInset: UiSpace.s1_5,
      ),
      UiSwitchSize.sm => const _UiSwitchSpec(
        width: 32,
        height: 18,
        knob: 14,
        hitInset: UiSpace.s2,
      ),
    };
  }
}
