import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/profile/utils/profile_habit_link.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class ProfileTemplatesSection extends StatelessWidget {
  const ProfileTemplatesSection({
    super.key,
    required this.templates,
    required this.isOwner,
    required this.username,
  });

  final List<HabitTemplate> templates;
  final bool isOwner;
  final String username;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiSectionCard(
      heading: 'Habit Templates',
      child: templates.isEmpty
          ? const UiEmptyState(
              message: 'No custom habit templates.',
              variant: UiEmptyStateVariant.compact,
            )
          : Column(
              spacing: UiSpace.s2,
              children: [
                for (final template in templates)
                  UiPressable(
                    onTap: () => context.push(
                      profileHabitPath(
                        template.id,
                        username: isOwner ? null : username,
                      ),
                    ),
                    builder: (context, pressed) => Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(UiSpace.s2_5),
                      decoration: BoxDecoration(
                        color: pressed ? ui.hover : ui.surface,
                        borderRadius: UiRadius.brXl,
                        border: Border.all(color: ui.border),
                      ),
                      child: Row(
                        spacing: UiSpace.s2_5,
                        children: [
                          Container(
                            width: UiSpace.s6,
                            height: UiSpace.s6,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: ui.surfaceRaised,
                              borderRadius: UiRadius.brLg,
                              border: Border.all(color: ui.border),
                            ),
                            child: FaIcon(
                              FontAwesomeIcons.leaf,
                              size: UiIconSize.sm,
                              color: ui.accent,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                UiText(
                                  template.name,
                                  size: UiTextSize.sm,
                                  weight: UiWeight.semibold,
                                  color: ui.textHeading,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                UiText(
                                  template.categoryName,
                                  size: UiTextSize.s11,
                                  color: ui.textMuted,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
