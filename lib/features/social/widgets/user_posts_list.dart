import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

const _userPostsPageSize = 10;

class UserPostsList extends ConsumerStatefulWidget {
  const UserPostsList({super.key, required this.username});

  final String username;

  @override
  ConsumerState<UserPostsList> createState() => _UserPostsListState();
}

class _UserPostsListState extends ConsumerState<UserPostsList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fetch();
    });
  }

  @override
  void didUpdateWidget(UserPostsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.username != widget.username) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _fetch();
      });
    }
  }

  void _fetch() {
    ref
        .read(socialFeedProvider.notifier)
        .fetchUserPosts(widget.username, size: _userPostsPageSize);
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(socialFeedProvider);
    final notifier = ref.read(socialFeedProvider.notifier);
    final matches = state.userPostsKey == widget.username;
    final List<FeedPost> visible = matches ? state.userPosts : const [];
    final loading = matches && state.userPostsLoading;
    final error = matches ? state.userPostsError : null;
    final mine = ref.watch(currentUsernameProvider) == widget.username;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s3_5,
      children: [
        for (final post in visible)
          FeedPostCard(key: ValueKey(post.id), post: post),
        if (loading && visible.isEmpty)
          const UiSkeletonPost()
        else if (!loading && error == null && visible.isEmpty)
          UiEmptyState(
            message: mine ? 'Share your first win' : 'No posts yet',
            description: mine
                ? 'Post a habit streak, a lesson or a small win.'
                : 'Posts they share will show up here.',
            icon: FontAwesomeIcons.camera,
            actionLabel: mine ? 'New post' : null,
            actionIcon: FontAwesomeIcons.plus,
            onAction: mine ? () => showCreatePostSheet(context) : null,
          ),
        if (error != null)
          Column(
            spacing: UiSpace.s2,
            children: [
              UiText(
                error,
                align: TextAlign.center,
                size: UiTextSize.xs,
                color: ui.textMuted,
              ),
              UiButton(
                label: 'Retry',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.xs,
                onPressed: () =>
                    visible.isEmpty ? _fetch() : notifier.loadMoreUserPosts(),
              ),
            ],
          ),
        if (loading && visible.isNotEmpty) const UiSkeletonPost(),
      ],
    );
  }
}
