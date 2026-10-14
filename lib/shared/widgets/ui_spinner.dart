import 'package:flutter/material.dart';

import '../theme/ui.dart';

enum UiSpinnerSize { xs, sm, md }

class UiSpinner extends StatelessWidget {
  const UiSpinner({super.key, this.size = UiSpinnerSize.sm, this.color});

  final UiSpinnerSize size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final spec = _UiSpinnerSpec.of(size);
    return SizedBox.square(
      dimension: spec.dimension,
      child: CircularProgressIndicator(
        strokeWidth: spec.strokeWidth,
        color: color ?? context.ui.accent,
      ),
    );
  }
}

class _UiSpinnerSpec {
  const _UiSpinnerSpec({required this.dimension, required this.strokeWidth});

  final double dimension;
  final double strokeWidth;

  static _UiSpinnerSpec of(UiSpinnerSize size) {
    return switch (size) {
      UiSpinnerSize.xs => const _UiSpinnerSpec(
        dimension: UiIconSize.sm,
        strokeWidth: 1.5,
      ),
      UiSpinnerSize.sm => const _UiSpinnerSpec(
        dimension: UiIconSize.md,
        strokeWidth: 2,
      ),
      UiSpinnerSize.md => const _UiSpinnerSpec(
        dimension: UiIconSize.xl,
        strokeWidth: 2.5,
      ),
    };
  }
}
