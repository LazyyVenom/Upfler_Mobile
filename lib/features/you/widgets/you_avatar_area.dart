import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_loadout.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_studio_sheet.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/shared/widgets/ui_avatar_edit_badge.dart';

class YouAvatarArea extends ConsumerWidget {
  const YouAvatarArea({super.key, required this.user});

  final UserMe user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(avatarMeProvider).value;
    final svg = me?.svgData ?? '';
    return UiAvatarEditBadge(
      onEdit: () => showAvatarStudio(context),
      avatar: UserAvatar(
        src: svg.isEmpty ? user.avatarUrl : svg,
        username: user.username,
        name: user.firstName,
        config: me == null ? null : pixelConfigFromLoadout(me.loadout),
        size: AvatarSize.xl,
      ),
    );
  }
}
