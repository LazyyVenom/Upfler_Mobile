import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/profile/models/profile_goal.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class ProfileGoalsSection extends StatelessWidget {
  const ProfileGoalsSection({super.key, required this.goals});

  final List<ProfileGoal> goals;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiSectionCard(
      heading: 'Current Goals',
      child: Column(
        spacing: 8,
        children: [
          for (final goal in goals)
            UiCard(
              size: UiCardSize.sm,
              child: Row(
                spacing: 10,
                children: [
                  FaIcon(
                    FontAwesomeIcons.circleCheck,
                    size: 14,
                    color: ui.accent,
                  ),
                  Expanded(
                    child: Text(
                      goal.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: uiTextStyle(
                        context,
                        fontSize: 14,
                        lineHeight: 20,
                        color: ui.textHeading,
                        fontWeight: FontWeight.w500,
                      ),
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
