import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';

class YouAvatarArea extends StatelessWidget {
  const YouAvatarArea({super.key, required this.user});

  final UserMe user;

  @override
  Widget build(BuildContext context) {
    return UserAvatar(
      src: user.avatarUrl,
      username: user.username,
      name: user.firstName,
      size: AvatarSize.xl,
    );
  }
}
