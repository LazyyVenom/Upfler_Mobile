import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    final hasMore = visible.length < state.userPostsTotal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        Text(
          'Posts',
          style: uiTextStyle(
            context,
            fontSize: 14,
            lineHeight: 20,
            color: ui.textHeading,
            fontWeight: FontWeight.w600,
          ),
        ),
        for (final post in visible)
          FeedPostCard(key: ValueKey(post.id), post: post),
        if (loading && visible.isEmpty)
          const _Notice('Loading...')
        else if (!loading && error == null && visible.isEmpty)
          const _Notice('No posts yet.'),
        if (error != null)
          Column(
            spacing: 8,
            children: [
              Text(
                error,
                textAlign: TextAlign.center,
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textMuted,
                ),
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
        if (error == null && visible.isNotEmpty && hasMore)
          Center(
            child: UiButton(
              label: 'Load more',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.xs,
              loading: loading,
              onPressed: () => notifier.loadMoreUserPosts(),
            ),
          ),
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          text,
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: context.ui.textMuted,
          ),
        ),
      ),
    );
  }
}
