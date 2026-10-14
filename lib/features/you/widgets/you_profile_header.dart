import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/you/widgets/you_avatar_area.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      spacing: 16,
      children: [
        YouAvatarArea(user: user),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: uiTextStyle(
                  context,
                  fontSize: 20,
                  lineHeight: 28,
                  color: ui.textHeading,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (username != null && username.isNotEmpty)
                Text(
                  '@$username',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textMuted,
                  ),
                ),
              Text(
                '${formatAmount(user.xpPoints)} XP',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
