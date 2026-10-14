import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitFieldLabel extends StatelessWidget {
  const HabitFieldLabel({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s1_5,
      children: [
        UiText(
          label,
          size: UiTextSize.sm,
          weight: UiWeight.semibold,
          color: context.ui.textHeading,
        ),
        child,
      ],
    );
  }
}
