import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/models/post_text.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

const _moreFromLimit = 3;

class MoreFromUser extends ConsumerStatefulWidget {
  const MoreFromUser({super.key, required this.username, required this.postId});

  final String username;
  final String postId;

  @override
  ConsumerState<MoreFromUser> createState() => _MoreFromUserState();
}

class _MoreFromUserState extends ConsumerState<MoreFromUser> {
  @override
  void initState() {
    super.initState();
    _fetch();
  }

  @override
  void didUpdateWidget(MoreFromUser oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.username != widget.username ||
        oldWidget.postId != widget.postId) {
      _fetch();
    }
  }

  void _fetch() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(socialFeedProvider.notifier)
          .fetchUserPosts(
            widget.username,
            size: _moreFromLimit,
            excludePostId: widget.postId,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(socialFeedProvider);
    final List<FeedPost> visible =
        state.userPostsKey == widget.username && state.userPostsError == null
        ? state.userPosts
        : const [];
    if (visible.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s2,
      children: [
        Wrap(
          children: [
            UiText(
              'More from ',
              size: UiTextSize.sm,
              weight: UiWeight.semibold,
              color: ui.textHeading,
            ),
            GestureDetector(
              onTap: () =>
                  context.push(tabPath(context, 'users/${widget.username}')),
              child: UiText(
                '@${widget.username}',
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.textHeading,
              ),
            ),
          ],
        ),
        for (final post in visible)
          UiPressable(
            key: ValueKey(post.id),
            onTap: () => context.push(tabPath(context, 'posts/${post.id}')),
            builder: (context, pressed) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s4,
                vertical: UiSpace.s3,
              ),
              decoration: BoxDecoration(
                color: pressed ? ui.hover : ui.surfaceRaised,
                borderRadius: UiRadius.brXl,
                border: Border.all(color: ui.border),
              ),
              child: UiText(
                postPreviewText(title: post.title, content: post.content),
                size: UiTextSize.sm,
                color: ui.text,
                maxLines: 2,
              ),
            ),
          ),
      ],
    );
  }
}
