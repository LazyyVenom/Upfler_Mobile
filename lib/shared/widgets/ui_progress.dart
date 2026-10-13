import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';

enum UiProgressCapsuleSize { xs, sm, md }

class UiProgressCapsule extends StatelessWidget {
  const UiProgressCapsule({
    super.key,
    required this.value,
    this.max = 100,
    this.size = UiProgressCapsuleSize.xs,
  });

  final num value;
  final num max;
  final UiProgressCapsuleSize size;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final height = _heightFor(size);
    final radius = BorderRadius.circular(height / 2);
    final percent = max > 0
        ? (value / max * 100).round().clamp(0, 100) / 100
        : 0.0;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surfaceOverlay.withValues(alpha: 0.8),
          borderRadius: radius,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: AnimatedFractionallySizedBox(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            alignment: Alignment.centerLeft,
            widthFactor: percent,
            heightFactor: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(color: ui.accent, borderRadius: radius),
            ),
          ),
        ),
      ),
    );
  }

  static double _heightFor(UiProgressCapsuleSize size) {
    return switch (size) {
      UiProgressCapsuleSize.xs => 4,
      UiProgressCapsuleSize.sm => 6,
      UiProgressCapsuleSize.md => 8,
    };
  }
}
