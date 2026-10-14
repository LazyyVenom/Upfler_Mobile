import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class ProfileAboutSection extends StatelessWidget {
  const ProfileAboutSection({super.key, required this.bio});

  final String bio;

  @override
  Widget build(BuildContext context) {
    return UiSectionCard(
      heading: 'About',
      child: UiText(
        bio,
        size: UiTextSize.sm,
        leading: UiLeading.relaxed,
        color: context.ui.text,
      ),
    );
  }
}
