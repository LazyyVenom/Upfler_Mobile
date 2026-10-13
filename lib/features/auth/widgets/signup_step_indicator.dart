import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      spacing: 6,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textMuted,
                ),
              ),
            ),
            Text(
              '$step/2',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
        Row(
          spacing: 8,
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
      duration: const Duration(milliseconds: 200),
      height: 6,
      decoration: BoxDecoration(
        color: filled ? ui.bold : ui.active,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
