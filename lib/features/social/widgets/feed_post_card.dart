import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/moderation/widgets/moderation_menu_button.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/models/post_text.dart';
import 'package:upfler_mobile/features/social/models/reaction_helpers.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/features/social/widgets/post_attachment_card.dart';
import 'package:upfler_mobile/features/social/widgets/post_markdown_body.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/relative_time.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_copy_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

class FeedPostCard extends ConsumerWidget {
  const FeedPostCard({
    super.key,
    required this.post,
    this.isDetail = false,
    this.onRemoved,
    this.onCommentTap,
  });

  final FeedPost post;
  final bool isDetail;
  final VoidCallback? onRemoved;
  final VoidCallback? onCommentTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final isSignedIn = ref.watch(sessionProvider.select((s) => s.isSignedIn));
    final me = ref.watch(currentUsernameProvider);
    final isAuthor =
        me != null && me.toLowerCase() == post.author.username.toLowerCase();
    final postPath = tabPath(context, 'posts/${post.id}');
    final authorPath = tabPath(context, 'users/${post.author.username}');
    final hasTitle = hasPostText(post.title);
    final hasBody = hasPostText(post.content);

    void openPost() {
      if (!isDetail) context.push(postPath);
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UiSpace.s4),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
        boxShadow: UiShadow.xs2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3_5,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s3,
            children: [
              Expanded(
                child: Row(
                  spacing: UiSpace.s3,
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
                            spacing: UiSpace.s2,
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: () => context.push(authorPath),
                                  child: UiText(
                                    post.author.name,
                                    size: UiTextSize.sm,
                                    weight: UiWeight.semibold,
                                    color: ui.text,
                                    maxLines: 1,
                                  ),
                                ),
                              ),
                              Tooltip(
                                message:
                                    'Level ${post.author.level} '
                                    '(${post.author.tierName})',
                                child: UiBadge(
                                  label: '${post.author.level}',
                                  size: UiBadgeSize.xs,
                                  icon: FaIcon(
                                    FontAwesomeIcons.bolt,
                                    size: UiIconSize.xs,
                                    color: ui.accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            spacing: UiSpace.s1_5,
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: () => context.push(authorPath),
                                  child: UiText(
                                    '@${post.author.username}',
                                    size: UiTextSize.xs,
                                    color: ui.textMuted,
                                    maxLines: 1,
                                  ),
                                ),
                              ),
                              UiText(
                                '·',
                                size: UiTextSize.xs,
                                color: ui.textMuted,
                              ),
                              GestureDetector(
                                onTap: () => context.push(postPath),
                                child: UiText(
                                  formatRelativeTime(
                                    post.createdAt,
                                    now: ref.watch(clockProvider)(),
                                    timeZone: ref.watch(
                                      profileTimeZoneProvider,
                                    ),
                                    style: RelativeTimeStyle.feedPost,
                                  ),
                                  size: UiTextSize.xs,
                                  color: ui.textMuted,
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
                spacing: UiSpace.s2,
                mainAxisSize: MainAxisSize.min,
                children: [
                  UiPublishingBadge(type: post.publishingType),
                  if (isAuthor)
                    Tooltip(
                      message: 'Delete post',
                      child: UiButton(
                        iconOnly: true,
                        variant: UiButtonVariant.ghost,
                        size: UiButtonSize.xs,
                        semanticLabel: 'Delete post',
                        leftIcon: const FaIcon(
                          FontAwesomeIcons.trash,
                          size: UiIconSize.sm,
                        ),
                        onPressed: () => _confirmDelete(context, ref),
                      ),
                    ),
                  if (isSignedIn && !isAuthor)
                    ModerationMenuButton(
                      key: const ValueKey('post-more'),
                      username: post.author.username,
                      reportTarget: PostReportTarget(post.id),
                      reportLabel: 'Report post',
                      blockLabel: 'Block @${post.author.username}',
                      onBlocked: onRemoved,
                    ),
                ],
              ),
            ],
          ),
          if (hasTitle || hasBody)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: openPost,
              child: ReplayMask(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: UiSpace.s2_5,
                  children: [
                    if (hasTitle)
                      UiText(
                        post.title!.trim(),
                        size: UiTextSize.base,
                        weight: UiWeight.semibold,
                        color: ui.textHeading,
                      ),
                    if (hasBody)
                      PostMarkdownBody(
                        data: post.content,
                        mentions: post.mentions,
                      ),
                  ],
                ),
              ),
            ),
          if (post.attachments.isNotEmpty)
            Column(
              spacing: UiSpace.s2_5,
              children: [
                for (final attachment in post.attachments)
                  PostAttachmentCard(
                    key: ValueKey(attachment.id),
                    attachment: attachment,
                    authorUsername: post.author.username,
                    isOwnPost: isAuthor,
                  ),
              ],
            ),
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: Wrap(
                  spacing: UiSpace.s1_5,
                  runSpacing: UiSpace.s1_5,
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
                  UiButton(
                    key: const ValueKey('post-comments-button'),
                    label: post.commentsCount > 0
                        ? '${post.commentsCount}'
                        : null,
                    iconOnly: post.commentsCount == 0,
                    semanticLabel: '${post.commentsCount} comments',
                    variant: UiButtonVariant.ghost,
                    size: UiButtonSize.xs,
                    leftIcon: const FaIcon(
                      FontAwesomeIcons.comment,
                      size: UiIconSize.sm,
                    ),
                    onPressed: isDetail
                        ? onCommentTap
                        : () => context.push('$postPath?$postComposeQuery=1'),
                  ),
                  Tooltip(
                    message: 'Copy link',
                    child: UiCopyAction(
                      text: postShareUrl(post.id),
                      errorText: 'Could not copy link',
                      builder: (context, copied, copy) => UiButton(
                        iconOnly: true,
                        variant: UiButtonVariant.ghost,
                        size: UiButtonSize.xs,
                        semanticLabel: copied ? 'Link copied' : 'Copy link',
                        foregroundColor: copied ? ui.success : null,
                        leftIcon: FaIcon(
                          copied
                              ? FontAwesomeIcons.check
                              : FontAwesomeIcons.link,
                          size: UiIconSize.sm,
                        ),
                        onPressed: copy,
                      ),
                    ),
                  ),
                  if (isSignedIn)
                    Tooltip(
                      message: post.isBookmarked ? 'Saved' : 'Save post',
                      child: UiButton(
                        iconOnly: true,
                        variant: UiButtonVariant.ghost,
                        size: UiButtonSize.xs,
                        semanticLabel: post.isBookmarked
                            ? 'Saved'
                            : 'Save post',
                        foregroundColor: post.isBookmarked ? ui.accent : null,
                        leftIcon: FaIcon(
                          post.isBookmarked
                              ? FontAwesomeIcons.solidBookmark
                              : FontAwesomeIcons.bookmark,
                          size: UiIconSize.sm,
                        ),
                        onPressed: () => runSocialAction(
                          context,
                          () => ref
                              .read(socialFeedProvider.notifier)
                              .toggleBookmark(post.id),
                          failure: 'Could not update bookmark',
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
      onRemoved?.call();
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
    return UiButton(
      label: count > 0 ? '$count' : null,
      iconOnly: count == 0,
      semanticLabel: count > 0 ? '${style.type.name}, $count' : style.type.name,
      variant: UiButtonVariant.outline,
      size: UiButtonSize.sm,
      foregroundColor: active ? null : ui.textMuted,
      tint: active ? style.color : null,
      leftIcon: FaIcon(style.icon, size: UiIconSize.sm),
      onPressed: onTap,
    );
  }
}
