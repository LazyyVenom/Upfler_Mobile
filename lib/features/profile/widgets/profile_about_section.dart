import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class ProfileAboutSection extends StatelessWidget {
  const ProfileAboutSection({super.key, required this.bio});

  final String bio;

  @override
  Widget build(BuildContext context) {
    return UiSectionCard(
      heading: 'About',
      child: Text(
        bio,
        style: uiTextStyle(
          context,
          fontSize: 14,
          lineHeight: 22,
          color: context.ui.text,
        ),
      ),
    );
  }
}
