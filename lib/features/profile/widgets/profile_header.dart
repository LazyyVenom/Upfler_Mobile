import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_loadout.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_studio_sheet.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/providers/profile_post_count_provider.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/profile/providers/public_profile_provider.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_social_links.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

int bestStreak(PublicProfile profile) {
  var best = 0;
  for (final list in profile.userProgress.values) {
    for (final habit in list) {
      if (habit.streak > best) best = habit.streak;
    }
  }
  return best;
}

class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    required this.mine,
    this.postsListed = false,
  });

  final PublicProfile profile;
  final bool mine;
  final bool postsListed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final username = profile.username;
    final name = profile.name.trim();
    final bio = profile.bio?.trim() ?? '';
    final notifier = ref.read(socialFeedProvider.notifier);
    final listed = ref.watch(
      socialFeedProvider.select(
        (s) => notifier.fullUserPostsTotal(s, username),
      ),
    );
    final posts =
        listed ??
        (postsListed
            ? null
            : ref.watch(profilePostCountProvider(username)).value);

    final socials = profile.socialProfiles;
    return Padding(
      padding: const EdgeInsets.only(top: UiSpace.s2, bottom: UiSpace.s4),
      child: Column(
        key: const ValueKey('profile-header'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Margin(
            child: Row(
              spacing: UiSpace.s4,
              children: [
                mine
                    ? _OwnAvatar(profile: profile)
                    : UserAvatar(
                        src: profile.avatarUrl,
                        username: username,
                        name: profile.name,
                        size: AvatarSize.xl,
                      ),
                Expanded(
                  child: Row(
                    children: [
                      _Count(
                        value: posts == null ? '–' : formatAmount(posts),
                        label: 'posts',
                      ),
                      _Count(
                        value: formatAmount(profile.followers),
                        label: 'followers',
                        onTap: () => context.push(
                          tabPath(context, 'users/$username/followers'),
                        ),
                      ),
                      _Count(
                        value: formatAmount(profile.following),
                        label: 'following',
                        onTap: () => context.push(
                          tabPath(context, 'users/$username/following'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: UiSpace.s3),
          _Margin(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s1_5,
              children: [
                UiText(
                  name.isEmpty ? '@$username' : name,
                  key: const ValueKey('profile-name'),
                  size: UiTextSize.base,
                  weight: UiWeight.bold,
                  color: ui.textHeading,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (profile.xpStatus != null || bestStreak(profile) > 0)
                  _LevelLine(profile: profile),
              ],
            ),
          ),
          if (bio.isNotEmpty) ...[
            const SizedBox(height: UiSpace.s2),
            _Margin(
              child: UiText(
                bio,
                key: const ValueKey('profile-bio'),
                size: UiTextSize.sm,
                color: ui.textSecondary,
              ),
            ),
          ],
          if (socials.isNotEmpty) ...[
            const SizedBox(height: UiSpace.s2),
            _Margin(child: ProfileSocialLinks(profiles: socials)),
          ],
          if (profile.interests.isNotEmpty) ...[
            const SizedBox(height: UiSpace.s3),
            SingleChildScrollView(
              key: const ValueKey('profile-interests'),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
              child: Row(
                spacing: UiSpace.s1_5,
                children: [
                  for (final interest in profile.interests)
                    UiChip(label: interest.name),
                ],
              ),
            ),
          ],
          const SizedBox(height: UiSpace.s4),
          _Margin(
            child: Row(
              key: const ValueKey('profile-actions'),
              spacing: UiSpace.s2,
              children: [
                Expanded(
                  child: _ActionSlot(
                    child: mine
                        ? UiButton(
                            key: const ValueKey('profile-edit'),
                            label: 'Edit profile',
                            variant: UiButtonVariant.secondary,
                            size: UiButtonSize.md,
                            leftIcon: FaIcon(
                              FontAwesomeIcons.pen,
                              size: UiIconSize.compact,
                              color: ui.accent,
                            ),
                            onPressed: () =>
                                context.push('/you/settings/profile'),
                          )
                        : UiFollowButton(
                            key: const ValueKey('profile-follow'),
                            isFollowing: profile.youFollow,
                            followsYou: profile.followsYou,
                            size: UiFollowButtonSize.md,
                            onToggle: () {
                              final notifier = ref.read(
                                publicProfileProvider(username).notifier,
                              );
                              return profile.youFollow
                                  ? notifier.unfollow()
                                  : notifier.follow();
                            },
                            onError: (error) {
                              if (!context.mounted) return;
                              UiToast.of(context).push(
                                text: apiErrorMessage(
                                  error,
                                  profile.youFollow
                                      ? 'Could not unfollow user'
                                      : 'Could not follow user',
                                ),
                              );
                            },
                          ),
                  ),
                ),
                Expanded(
                  child: _ActionSlot(
                    child: UiCopyAction(
                      text: profileShareUrl(username),
                      errorText: 'Could not copy link',
                      builder: (context, copied, copy) => UiButton(
                        key: const ValueKey('profile-share'),
                        label: copied ? 'Copied' : 'Share profile',
                        variant: UiButtonVariant.outline,
                        size: UiButtonSize.md,
                        leftIcon: FaIcon(
                          copied
                              ? FontAwesomeIcons.check
                              : FontAwesomeIcons.link,
                          size: UiIconSize.compact,
                          color: copied ? ui.success : ui.textMuted,
                        ),
                        onPressed: copy,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String profileShareUrl(String username) =>
    '${Env.shareOrigin}/u/${Uri.encodeComponent(username)}';

class _ActionSlot extends StatelessWidget {
  const _ActionSlot({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: child,
        ),
      ),
    );
  }
}

class _Margin extends StatelessWidget {
  const _Margin({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
      child: child,
    );
  }
}

class _OwnAvatar extends ConsumerWidget {
  const _OwnAvatar({required this.profile});

  final PublicProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(avatarMeProvider).value;
    final svg = me?.svgData ?? '';
    return UiAvatarEditBadge(
      onEdit: () => showAvatarStudio(context),
      avatar: UserAvatar(
        src: svg.isEmpty ? profile.avatarUrl : svg,
        username: profile.username,
        name: profile.name,
        config: me == null ? null : pixelConfigFromLoadout(me.loadout),
        size: AvatarSize.xl,
      ),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count({required this.value, required this.label, this.onTap});

  final String value;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Expanded(
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) => Padding(
          padding: const EdgeInsets.all(UiSpace.s1),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                UiText(
                  value,
                  size: UiTextSize.base,
                  weight: UiWeight.bold,
                  color: ui.textHeading,
                ),
                UiText(
                  label,
                  size: UiTextSize.xs,
                  color: pressed ? ui.text : ui.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LevelLine extends StatelessWidget {
  const _LevelLine({required this.profile});

  final PublicProfile profile;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final xp = profile.xpStatus;
    final streak = bestStreak(profile);
    final levelName = xp == null
        ? ''
        : xp.levelName.isEmpty
        ? xp.tier
        : xp.levelName;
    final next = xp?.xpForNextLevel;
    return Row(
      key: const ValueKey('profile-level-line'),
      spacing: UiSpace.s1,
      children: [
        if (xp != null)
          Flexible(
            child: UiText(
              'Lvl ${xp.level} $levelName'.trim(),
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.textMuted,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        if (xp != null && streak > 0)
          UiText('·', size: UiTextSize.xs, color: ui.textMuted),
        if (streak > 0) ...[
          FaIcon(
            FontAwesomeIcons.fire,
            size: UiIconSize.xs,
            color: ui.textMuted,
          ),
          UiText(
            '$streak',
            size: UiTextSize.xs,
            weight: UiWeight.semibold,
            color: ui.textMuted,
          ),
        ],
        if (xp != null) ...[
          const SizedBox(width: UiSpace.s2),
          Expanded(
            child: UiProgressCapsule(
              key: const ValueKey('profile-level-bar'),
              value: xp.isMaxLevel ? 1 : (next == null ? 0 : xp.xpIntoLevel),
              max: xp.isMaxLevel || next == null || next <= 0 ? 1 : next,
            ),
          ),
        ],
      ],
    );
  }
}
