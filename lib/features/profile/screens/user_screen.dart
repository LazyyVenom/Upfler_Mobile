import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/providers/public_profile_provider.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_about_section.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_detail_top_bar.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_follow_button.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_goals_section.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_habits_section.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_header.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_interests.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_templates_section.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/user_posts_list.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class UserScreen extends ConsumerStatefulWidget {
  const UserScreen({super.key, required this.username});

  final String username;

  @override
  ConsumerState<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends ConsumerState<UserScreen> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients || _scroll.position.extentAfter >= 400) return;
    if (ref.read(socialFeedProvider).userPostsKey != widget.username) return;
    ref.read(socialFeedProvider.notifier).loadMoreUserPosts();
  }

  Future<void> _refresh() {
    final username = widget.username;
    return runSocialAction(context, () async {
      ref.invalidate(publicProfileProvider(username));
      await ref.read(publicProfileProvider(username).future);
    }, failure: 'Could not load profile.');
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final username = widget.username;
    final profile = ref.watch(publicProfileProvider(username));
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: Column(
          children: [
            ProfileDetailTopBar(title: '@$username'),
            Expanded(
              child: profile.when(
                loading: () => const _ProfileStatus(text: 'Loading profile...'),
                error: (error, _) => statusOf(error) == 404
                    ? const _ProfileStatus(text: 'User not found.')
                    : _ProfileStatus(
                        text: 'Could not load profile.',
                        onRetry: () =>
                            ref.invalidate(publicProfileProvider(username)),
                      ),
                data: (data) => _buildProfile(context, data),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile(BuildContext context, PublicProfile data) {
    final ui = context.ui;
    final username = widget.username;
    final habits = [for (final list in data.userProgress.values) ...list];
    final goals = [for (final list in data.goals.values) ...list];
    final bio = data.bio?.trim();

    return RefreshIndicator(
      color: ui.accent,
      onRefresh: _refresh,
      child: ListView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14,
            children: [
              ProfileHeader(profile: data, actions: _actions(context, data)),
              if (bio != null && bio.isNotEmpty) ProfileAboutSection(bio: bio),
              if (data.interests.isNotEmpty)
                UiSectionCard(
                  heading: 'Interests & Focus Areas',
                  child: ProfileInterests(interests: data.interests),
                ),
              if (goals.isNotEmpty) ProfileGoalsSection(goals: goals),
              UserPostsList(username: username),
              ProfileHabitsSection(
                habits: habits,
                isOwner: data.mine,
                username: username,
              ),
              ProfileTemplatesSection(
                templates: data.habitTemplates,
                isOwner: data.mine,
                username: username,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actions(BuildContext context, PublicProfile data) {
    if (!data.mine) {
      final notifier = ref.read(
        publicProfileProvider(widget.username).notifier,
      );
      return ProfileFollowButton(
        following: data.youFollow,
        followsYou: data.followsYou,
        size: UiButtonSize.sm,
        failure: data.youFollow
            ? 'Could not unfollow user'
            : 'Could not follow user',
        onToggle: data.youFollow ? notifier.unfollow : notifier.follow,
      );
    }
    return Row(
      spacing: 8,
      children: [
        UiButton(
          label: 'Treasures',
          variant: UiButtonVariant.accent,
          size: UiButtonSize.sm,
          leftIcon: const FaIcon(FontAwesomeIcons.gem, size: 12),
          onPressed: () => context.go('/treasures'),
        ),
        UiButton(
          label: 'Edit Profile',
          variant: UiButtonVariant.outline,
          size: UiButtonSize.sm,
          onPressed: () => context.go('/you'),
        ),
      ],
    );
  }
}

class _ProfileStatus extends StatelessWidget {
  const _ProfileStatus({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Text(
            text,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
          if (onRetry != null)
            UiButton(
              label: 'Retry',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.xs,
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}
