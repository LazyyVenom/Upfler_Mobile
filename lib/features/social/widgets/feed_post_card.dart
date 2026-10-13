import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/models/reaction_helpers.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/utils/post_markdown_style.dart';
import 'package:upfler_mobile/features/social/utils/post_time.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/post_attachment_card.dart';
import 'package:upfler_mobile/features/social/widgets/publishing_type_badge.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class FeedPostCard extends ConsumerWidget {
  const FeedPostCard({
    super.key,
    required this.post,
    this.isDetail = false,
    this.onDeleted,
  });

  final FeedPost post;
  final bool isDetail;
  final VoidCallback? onDeleted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final isSignedIn = ref.watch(sessionProvider.select((s) => s.isSignedIn));
    final me = ref.watch(currentUsernameProvider);
    final isAuthor =
        me != null && me.toLowerCase() == post.author.username.toLowerCase();
    final postPath = '/p/${post.id}';
    final authorPath = '/u/${post.author.username}';

    void openPost() {
      if (!isDetail) context.push(postPath);
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Expanded(
                child: Row(
                  spacing: 12,
                  children: [
                    UserAvatar(
                      src: post.author.avatarUrl,
                      name: post.author.name,
                      username: post.author.username,
                      size: 36,
                      onTap: () => context.push(authorPath),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: () => context.push(authorPath),
                                  child: Text(
                                    post.author.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: uiTextStyle(
                                      context,
                                      fontSize: 14,
                                      lineHeight: 20,
                                      color: ui.text,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              _LevelTag(
                                level: post.author.level,
                                tierName: post.author.tierName,
                              ),
                            ],
                          ),
                          Row(
                            spacing: 6,
                            children: [
                              Flexible(
                                child: Text(
                                  '@${post.author.username}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: uiTextStyle(
                                    context,
                                    fontSize: 12,
                                    lineHeight: 16,
                                    color: ui.textMuted,
                                  ),
                                ),
                              ),
                              Text(
                                '·',
                                style: uiTextStyle(
                                  context,
                                  fontSize: 12,
                                  lineHeight: 16,
                                  color: ui.textMuted,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => context.push(postPath),
                                child: Text(
                                  formatRelativePostTime(post.createdAt),
                                  style: uiTextStyle(
                                    context,
                                    fontSize: 12,
                                    lineHeight: 16,
                                    color: ui.textMuted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                spacing: 8,
                mainAxisSize: MainAxisSize.min,
                children: [
                  PublishingTypeBadge(type: post.publishingType),
                  if (isAuthor)
                    Tooltip(
                      message: 'Delete post',
                      child: UiPressable(
                        onTap: () => _confirmDelete(context, ref),
                        builder: (context, pressed) => Padding(
                          padding: const EdgeInsets.all(6),
                          child: FaIcon(
                            FontAwesomeIcons.trash,
                            size: 11,
                            color: pressed ? ui.danger : ui.textMuted,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: openPost,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                if (post.title != null && post.title!.isNotEmpty)
                  Text(
                    post.title!,
                    style: uiTextStyle(
                      context,
                      fontSize: 16,
                      lineHeight: 22,
                      color: ui.textHeading,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                MarkdownBody(
                  data: post.content,
                  shrinkWrap: true,
                  styleSheet: postMarkdownStyle(context),
                  checkboxBuilder: (value) => postCheckbox(context, value),
                ),
              ],
            ),
          ),
          if (post.attachments.isNotEmpty)
            Column(
              spacing: 10,
              children: [
                for (final attachment in post.attachments)
                  PostAttachmentCard(
                    key: ValueKey(attachment.id),
                    attachment: attachment,
                  ),
              ],
            ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final reaction in _reactionStyles(ui))
                      _ReactionButton(
                        style: reaction,
                        active: post.userReactions.isOn(reaction.type),
                        count: post.reactions.countOf(reaction.type),
                        onTap: () => _react(
                          context,
                          ref,
                          reaction.type,
                          isSignedIn: isSignedIn,
                        ),
                      ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Tooltip(
                    message: 'Copy link',
                    child: UiPressable(
                      onTap: () => copyPostLink(context, post.id),
                      builder: (context, pressed) => Padding(
                        padding: const EdgeInsets.all(6),
                        child: FaIcon(
                          FontAwesomeIcons.link,
                          size: 11,
                          color: pressed ? ui.text : ui.textMuted,
                        ),
                      ),
                    ),
                  ),
                  if (isSignedIn)
                    Tooltip(
                      message: post.isBookmarked ? 'Saved' : 'Save post',
                      child: UiPressable(
                        onTap: () => runSocialAction(
                          context,
                          () => ref
                              .read(socialFeedProvider.notifier)
                              .toggleBookmark(post.id),
                          failure: 'Could not update bookmark',
                        ),
                        builder: (context, pressed) => Padding(
                          padding: const EdgeInsets.all(6),
                          child: FaIcon(
                            post.isBookmarked
                                ? FontAwesomeIcons.solidBookmark
                                : FontAwesomeIcons.bookmark,
                            size: 11,
                            color: post.isBookmarked
                                ? ui.accent
                                : (pressed ? ui.text : ui.textMuted),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _react(
    BuildContext context,
    WidgetRef ref,
    ReactionType type, {
    required bool isSignedIn,
  }) {
    if (!isSignedIn) {
      goToLogin(context);
      return;
    }
    runSocialAction(
      context,
      () => ref.read(socialFeedProvider.notifier).toggleReaction(post.id, type),
      failure: 'Could not update reaction',
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Delete this post?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    await runSocialAction(context, () async {
      await ref.read(socialFeedProvider.notifier).deletePost(post.id);
      onDeleted?.call();
    }, failure: 'Could not delete post');
  }
}

class _ReactionStyle {
  const _ReactionStyle({
    required this.type,
    required this.icon,
    required this.color,
  });

  final ReactionType type;
  final FaIconData icon;
  final Color color;
}

List<_ReactionStyle> _reactionStyles(UiColors ui) => [
  _ReactionStyle(
    type: ReactionType.fire,
    icon: FontAwesomeIcons.fire,
    color: ui.warning,
  ),
  _ReactionStyle(
    type: ReactionType.clap,
    icon: FontAwesomeIcons.handsClapping,
    color: ui.accent,
  ),
  _ReactionStyle(
    type: ReactionType.rocket,
    icon: FontAwesomeIcons.rocket,
    color: ui.info,
  ),
  _ReactionStyle(
    type: ReactionType.inspired,
    icon: FontAwesomeIcons.lightbulb,
    color: ui.success,
  ),
];

class _ReactionButton extends StatelessWidget {
  const _ReactionButton({
    required this.style,
    required this.active,
    required this.count,
    required this.onTap,
  });

  final _ReactionStyle style;
  final bool active;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = active ? style.color : ui.textMuted;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: active
              ? style.color.withValues(alpha: 0.15)
              : ui.surface.withValues(alpha: pressed ? 1 : 0.6),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active
                ? style.color.withValues(alpha: 0.3)
                : ui.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            FaIcon(style.icon, size: 12, color: color),
            Text(
              '$count',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: active ? color : ui.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LevelTag extends StatelessWidget {
  const _LevelTag({required this.level, required this.tierName});

  final int level;
  final String tierName;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Tooltip(
      message: 'Level $level ($tierName)',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: ui.surface.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: ui.borderSubtle),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            FaIcon(FontAwesomeIcons.bolt, size: 9, color: ui.accent),
            Text(
              '$level',
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
