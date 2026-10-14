import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/profile/models/profile_goal.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class ProfileGoalsSection extends StatelessWidget {
  const ProfileGoalsSection({super.key, required this.goals});

  final List<ProfileGoal> goals;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiSectionCard(
      heading: 'Current Goals',
      child: Column(
        spacing: UiSpace.s2,
        children: [
          for (final goal in goals)
            UiCard(
              size: UiCardSize.sm,
              child: Row(
                spacing: UiSpace.s2_5,
                children: [
                  FaIcon(
                    FontAwesomeIcons.circleCheck,
                    size: UiIconSize.md,
                    color: ui.accent,
                  ),
                  Expanded(
                    child: UiText(
                      goal.title,
                      size: UiTextSize.sm,
                      weight: UiWeight.medium,
                      color: ui.textHeading,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
