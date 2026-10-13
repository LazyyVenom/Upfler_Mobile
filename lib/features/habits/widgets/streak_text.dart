import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class StreakText extends StatelessWidget {
  const StreakText({super.key, required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 3,
      children: [
        FaIcon(FontAwesomeIcons.fire, size: 10, color: ui.warning),
        Text(
          '$streak',
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: ui.warning,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
