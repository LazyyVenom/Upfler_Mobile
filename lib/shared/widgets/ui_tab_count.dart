import 'package:flutter/material.dart';

import '../theme/ui.dart';

class UiTabCount extends StatelessWidget {
  const UiTabCount({super.key, required this.count, this.active = false});

  final int count;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: active
            ? ui.accent.withValues(alpha: 0.15)
            : ui.surfaceOverlay.withValues(alpha: 0.6),
        border: Border.all(
          color: active
              ? ui.accent.withValues(alpha: 0.3)
              : ui.border.withValues(alpha: 0.7),
        ),
        borderRadius: UiRadius.brFull,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: UiSpace.s1_5,
          vertical: UiSpace.s0_5,
        ),
        child: Text(
          '$count',
          style: context.text(
            UiTextSize.s11,
            weight: UiWeight.semibold,
            color: active ? ui.accent : ui.textMuted,
            leading: UiLeading.none,
            tabular: true,
          ),
        ),
      ),
    );
  }
}
