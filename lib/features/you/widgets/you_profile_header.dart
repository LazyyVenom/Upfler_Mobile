import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/you/widgets/you_avatar_area.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class YouProfileHeader extends StatelessWidget {
  const YouProfileHeader({super.key, required this.user});

  final UserMe user;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final fullName = [
      user.firstName,
      if (user.lastName case final last? when last.isNotEmpty) last,
    ].join(' ');
    final username = user.username;
    return Row(
      spacing: UiSpace.s4,
      children: [
        YouAvatarArea(user: user),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s1,
            children: [
              UiText(
                fullName,
                size: UiTextSize.xl,
                weight: UiWeight.bold,
                color: ui.textHeading,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (username != null && username.isNotEmpty)
                UiText(
                  '@$username',
                  size: UiTextSize.sm,
                  color: ui.textMuted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              UiText(
                '${formatAmount(user.xpPoints)} XP',
                size: UiTextSize.xs,
                weight: UiWeight.semibold,
                color: ui.accent,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
