import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      spacing: 8,
      children: [
        Wrap(
          children: [
            Text(
              'More from ',
              style: uiTextStyle(
                context,
                fontSize: 14,
                lineHeight: 20,
                color: ui.textHeading,
                fontWeight: FontWeight.w600,
              ),
            ),
            GestureDetector(
              onTap: () => context.push('/u/${widget.username}'),
              child: Text(
                '@${widget.username}',
                style: uiTextStyle(
                  context,
                  fontSize: 14,
                  lineHeight: 20,
                  color: ui.textHeading,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        for (final post in visible)
          UiPressable(
            key: ValueKey(post.id),
            onTap: () => context.push('/p/${post.id}'),
            builder: (context, pressed) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: pressed ? ui.hover : ui.surfaceRaised,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ui.border),
              ),
              child: Text(
                post.title?.isNotEmpty == true ? post.title! : post.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: uiTextStyle(
                  context,
                  fontSize: 14,
                  lineHeight: 20,
                  color: ui.text,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
