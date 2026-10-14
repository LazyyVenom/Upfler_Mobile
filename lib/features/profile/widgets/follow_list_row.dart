import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_item.dart';
import 'package:upfler_mobile/features/social/widgets/social_follow_button.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class FollowListRow extends StatelessWidget {
  const FollowListRow({
    super.key,
    required this.item,
    required this.isSelf,
    required this.onOpen,
    required this.onToggleFollow,
  });

  final FollowListItem item;
  final bool isSelf;
  final VoidCallback onOpen;
  final Future<void> Function() onToggleFollow;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: onOpen,
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          UserAvatar(
            src: item.avatarUrl,
            username: item.username,
            name: item.name,
            size: AvatarSize.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiText(
                  item.name,
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                UiText(
                  '@${item.username}',
                  size: UiTextSize.s11,
                  color: ui.textMuted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (!isSelf)
            SocialFollowButton(
              isFollowing: item.youFollow,
              followsYou: item.followsYou,
              onToggle: onToggleFollow,
            ),
        ],
      ),
    );
  }
}
