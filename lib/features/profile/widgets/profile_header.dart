import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/gamification/widgets/xp_bar.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_social_links.dart';
import 'package:upfler_mobile/features/you/data/country_names.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    required this.actions,
  });

  final PublicProfile profile;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final username = profile.username;
    final name = profile.name.trim();
    final country = profile.countryCode == null
        ? null
        : countryNames[profile.countryCode];
    final xp = profile.xpStatus;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              UserAvatar(
                src: profile.avatarUrl,
                username: username,
                name: profile.name,
                size: 76,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Text(
                      name.isEmpty ? '@$username' : name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: uiTextStyle(
                        context,
                        fontSize: 18,
                        lineHeight: 24,
                        color: ui.textHeading,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      country == null ? '@$username' : '@$username · $country',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: uiTextStyle(
                        context,
                        fontSize: 14,
                        lineHeight: 20,
                        color: ui.textMuted,
                      ),
                    ),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _CountLink(
                          count: profile.followers,
                          label: 'Followers',
                          onTap: () => context.push('/u/$username/followers'),
                        ),
                        Text(
                          '·',
                          style: uiTextStyle(
                            context,
                            fontSize: 14,
                            lineHeight: 20,
                            color: ui.borderBold,
                          ),
                        ),
                        _CountLink(
                          count: profile.following,
                          label: 'Following',
                          onTap: () => context.push('/u/$username/following'),
                        ),
                      ],
                    ),
                    if (xp != null)
                      XpBar(
                        level: xp.level,
                        levelName: xp.levelName,
                        tier: xp.tier,
                        xpIntoLevel: xp.xpIntoLevel,
                        xpForNextLevel: xp.xpForNextLevel,
                        isMaxLevel: xp.isMaxLevel,
                      ),
                  ],
                ),
              ),
            ],
          ),
          actions,
          if (profile.socialProfiles.isNotEmpty)
            ProfileSocialLinks(profiles: profile.socialProfiles),
        ],
      ),
    );
  }
}

class _CountLink extends StatelessWidget {
  const _CountLink({
    required this.count,
    required this.label,
    required this.onTap,
  });

  final int count;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$count',
              style: TextStyle(fontWeight: FontWeight.w700, color: ui.text),
            ),
            TextSpan(text: ' $label'),
          ],
        ),
        style: uiTextStyle(
          context,
          fontSize: 14,
          lineHeight: 20,
          color: pressed ? ui.text : ui.textMuted,
        ),
      ),
    );
  }
}
