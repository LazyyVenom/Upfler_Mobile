import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';

class SocialFollowButton extends StatelessWidget {
  const SocialFollowButton({
    super.key,
    required this.isFollowing,
    required this.onToggle,
    this.followsYou = false,
    this.failure = 'Could not update follow',
    this.size = UiFollowButtonSize.sm,
  });

  final bool isFollowing;
  final bool followsYou;
  final Future<void> Function() onToggle;
  final String failure;
  final UiFollowButtonSize size;

  @override
  Widget build(BuildContext context) {
    return UiFollowButton(
      isFollowing: isFollowing,
      followsYou: followsYou,
      size: size,
      onToggle: () => runSocialAction(context, onToggle, failure: failure),
    );
  }
}
