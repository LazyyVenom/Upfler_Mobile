import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/profile/utils/profile_habit_link.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Center(
                child: Text(
                  'No custom habit templates.',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textMuted,
                  ),
                ),
              ),
            )
          : Column(
              spacing: 8,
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
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: pressed ? ui.hover : ui.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: ui.border),
                      ),
                      child: Row(
                        spacing: 10,
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: ui.surfaceRaised,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: ui.border),
                            ),
                            child: FaIcon(
                              FontAwesomeIcons.leaf,
                              size: 11,
                              color: ui.accent,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  template.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: uiTextStyle(
                                    context,
                                    fontSize: 13,
                                    lineHeight: 18,
                                    color: ui.textHeading,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  template.categoryName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: uiTextStyle(
                                    context,
                                    fontSize: 11,
                                    lineHeight: 14,
                                    color: ui.textMuted,
                                  ),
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
