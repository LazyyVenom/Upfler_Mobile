import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_item.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_follow_button.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
        spacing: 10,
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
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '@${item.username}',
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
          if (!isSelf)
            ProfileFollowButton(
              following: item.youFollow,
              followsYou: item.followsYou,
              size: UiButtonSize.xs,
              failure: 'Could not update follow',
              onToggle: onToggleFollow,
            ),
        ],
      ),
    );
  }
}
