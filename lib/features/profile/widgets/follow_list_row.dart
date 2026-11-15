import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_item.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/features/social/widgets/social_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';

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
    return PersonRow(
      username: item.username,
      name: item.name,
      avatarUrl: item.avatarUrl,
      onTap: onOpen,
      trailing: isSelf
          ? null
          : SocialFollowButton(
              isFollowing: item.youFollow,
              followsYou: item.followsYou,
              size: UiFollowButtonSize.xs,
              onToggle: onToggleFollow,
            ),
    );
  }
}
