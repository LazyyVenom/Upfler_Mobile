import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s3_5,
      children: [
        UiText(
          'Posts',
          size: UiTextSize.sm,
          weight: UiWeight.semibold,
          color: ui.textHeading,
        ),
        for (final post in visible)
          FeedPostCard(key: ValueKey(post.id), post: post),
        if (loading && visible.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: UiSpace.s6),
            child: UiEmptyState(
              message: 'Loading...',
              variant: UiEmptyStateVariant.compact,
            ),
          )
        else if (!loading && error == null && visible.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: UiSpace.s6),
            child: UiEmptyState(
              message: 'No posts yet.',
              variant: UiEmptyStateVariant.compact,
            ),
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
        if (loading && visible.isNotEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: UiSpace.s6),
            child: UiEmptyState(
              message: 'Loading...',
              variant: UiEmptyStateVariant.compact,
            ),
          ),
      ],
    );
  }
}
