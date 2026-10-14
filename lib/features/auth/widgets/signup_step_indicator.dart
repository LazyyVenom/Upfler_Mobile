import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class SignupStepIndicator extends StatelessWidget {
  const SignupStepIndicator({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final label = step == 1
        ? 'Step 1: Account Credentials'
        : 'Step 2: Profile & Identity';
    return Column(
      spacing: UiSpace.s1_5,
      children: [
        Row(
          children: [
            Expanded(
              child: UiText(label, size: UiTextSize.xs, color: ui.textMuted),
            ),
            UiText('$step/2', size: UiTextSize.xs, color: ui.textMuted),
          ],
        ),
        Row(
          spacing: UiSpace.s2,
          children: [
            Expanded(child: _Segment(filled: step >= 1)),
            Expanded(child: _Segment(filled: step == 2)),
          ],
        ),
      ],
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.filled});

  final bool filled;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return AnimatedContainer(
      duration: UiMotion.normal,
      height: UiSpace.s1_5,
      decoration: BoxDecoration(
        color: filled ? ui.bold : ui.active,
        borderRadius: UiRadius.brFull,
      ),
    );
  }
}
