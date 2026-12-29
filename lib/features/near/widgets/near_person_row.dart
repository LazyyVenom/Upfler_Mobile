import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/moderation/widgets/moderation_menu_button.dart';
import 'package:upfler_mobile/features/near/models/near.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/features/social/widgets/social_follow_button.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class NearPersonRow extends StatelessWidget {
  const NearPersonRow({
    super.key,
    required this.person,
    required this.onToggleFollow,
  });

  final NearPerson person;
  final Future<void> Function() onToggleFollow;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: () => context.push(tabPath(context, 'users/${person.username}')),
      builder: (context, pressed) => Container(
        constraints: const BoxConstraints(minHeight: personRowHeight),
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s2_5,
          UiSpace.s2,
          UiSpace.s2_5,
        ),
        color: pressed ? ui.surfaceOverlay : null,
        child: Row(
          spacing: UiSpace.s2,
          children: [
            UserAvatar(
              src: person.avatarUrl,
              name: person.name,
              username: person.username,
              size: personAvatarSize,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: UiSpace.s1),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: UiSpace.s0_5,
                  children: [
                    Row(
                      spacing: UiSpace.s2,
                      children: [
                        Flexible(
                          child: UiText(
                            person.name,
                            size: UiTextSize.sm,
                            weight: UiWeight.semibold,
                            color: ui.textHeading,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        UiStreakBadge(streak: person.streak),
                      ],
                    ),
                    UiText(
                      person.habits.map((habit) => habit.name).join(', '),
                      size: UiTextSize.xs,
                      color: ui.textMuted,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (person.loggedToday)
                      Row(
                        spacing: UiSpace.s1,
                        children: [
                          FaIcon(
                            FontAwesomeIcons.check,
                            size: UiIconSize.xs,
                            color: ui.accent,
                          ),
                          UiText(
                            'Done today',
                            size: UiTextSize.xs,
                            color: ui.textSecondary,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            SocialFollowButton(
              isFollowing: person.youFollow,
              followsYou: person.followsYou,
              size: UiFollowButtonSize.xs,
              onToggle: onToggleFollow,
            ),
            ModerationMenuButton(
              username: person.username,
              reportTarget: UserReportTarget(person.username),
              reportLabel: 'Report user',
              blockLabel: 'Block user',
            ),
          ],
        ),
      ),
    );
  }
}
