import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class StreakText extends StatelessWidget {
  const StreakText({super.key, required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: UiSpace.s1,
      children: [
        FaIcon(FontAwesomeIcons.fire, size: UiIconSize.xs, color: ui.warning),
        UiText(
          '$streak',
          size: UiTextSize.s11,
          weight: UiWeight.medium,
          color: ui.warning,
        ),
      ],
    );
  }
}
