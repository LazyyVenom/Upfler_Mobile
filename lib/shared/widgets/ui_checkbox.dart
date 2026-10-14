import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';

enum UiCheckboxSize { xs, sm, micro }

class UiCheckbox extends StatelessWidget {
  const UiCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.size = UiCheckboxSize.xs,
    this.semanticLabel,
    this.readOnly = false,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final UiCheckboxSize size;
  final String? semanticLabel;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiCheckboxSpec.of(size);
    final enabled = onChanged != null && !readOnly;

    final box = AnimatedContainer(
      duration: UiMotion.fast,
      curve: UiMotion.curve,
      width: spec.dimension,
      height: spec.dimension,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: value ? ui.accent : ui.surface,
        borderRadius: BorderRadius.circular(spec.radius),
        border: Border.all(
          color: value ? ui.accent : ui.borderBold.withValues(alpha: 0.7),
        ),
        boxShadow: value ? UiShadow.xs2 : null,
      ),
      child: value
          ? FaIcon(
              FontAwesomeIcons.check,
              size: spec.glyph,
              color: ui.accentContrast,
            )
          : null,
    );

    final padded = Padding(padding: EdgeInsets.all(spec.hitInset), child: box);

    if (readOnly) {
      return Semantics(
        checked: value,
        readOnly: true,
        label: semanticLabel,
        child: padded,
      );
    }

    return Semantics(
      checked: value,
      enabled: enabled,
      label: semanticLabel,
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? () => onChanged!(!value) : null,
          child: padded,
        ),
      ),
    );
  }
}

class _UiCheckboxSpec {
  const _UiCheckboxSpec({
    required this.dimension,
    required this.radius,
    required this.hitInset,
    required this.glyph,
  });

  final double dimension;
  final double radius;
  final double hitInset;
  final double glyph;

  static _UiCheckboxSpec of(UiCheckboxSize size) {
    return switch (size) {
      UiCheckboxSize.xs => const _UiCheckboxSpec(
        dimension: 16,
        radius: UiRadius.md,
        hitInset: UiSpace.s2,
        glyph: UiIconSize.micro,
      ),
      UiCheckboxSize.sm => const _UiCheckboxSpec(
        dimension: 20,
        radius: UiRadius.lg,
        hitInset: UiSpace.s1_5,
        glyph: UiIconSize.xs,
      ),
      UiCheckboxSize.micro => const _UiCheckboxSpec(
        dimension: 14,
        radius: UiRadius.base,
        hitInset: UiSpace.s2_5,
        glyph: UiIconSize.micro,
      ),
    };
  }
}
