import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/moderation/widgets/moderation_menu_button.dart';
import 'package:upfler_mobile/features/social/models/post_comment.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/mention_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/relative_time.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class CommentRow extends ConsumerWidget {
  const CommentRow({super.key, required this.comment});

  final PostComment comment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final author = comment.author;
    final me = ref.watch(currentUsernameProvider);
    final authorPath = tabPath(context, 'users/${author.username}');
    void openAuthor() => context.push(authorPath);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UiSpace.s3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3,
        children: [
          UserAvatar(
            src: author.avatarUrl,
            name: author.name,
            username: author.username,
            size: AvatarSize.sm,
            onTap: openAuthor,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s1,
              children: [
                GestureDetector(
                  onTap: openAuthor,
                  child: Row(
                    spacing: UiSpace.s1_5,
                    children: [
                      Flexible(
                        child: UiText(
                          author.name,
                          size: UiTextSize.sm,
                          weight: UiWeight.semibold,
                          color: ui.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Flexible(
                        child: UiText(
                          '@${author.username} · ${formatRelativeTime(comment.createdAt, now: ref.watch(clockProvider)(), timeZone: ref.watch(profileTimeZoneProvider), style: RelativeTimeStyle.feedPost)}',
                          size: UiTextSize.xs,
                          color: ui.textMuted,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                ReplayMask(
                  child: MentionText(
                    comment.content,
                    mentions: comment.mentions,
                  ),
                ),
              ],
            ),
          ),
          if (comment.canDelete)
            UiIconButton(
              key: ValueKey('comment-delete-${comment.id}'),
              icon: const FaIcon(FontAwesomeIcons.trash, size: UiIconSize.sm),
              semanticLabel: 'Delete comment',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              onPressed: () => _confirmDelete(context, ref),
            )
          else if (me != null &&
              me.toLowerCase() != author.username.toLowerCase())
            ModerationMenuButton(
              key: ValueKey('comment-more-${comment.id}'),
              username: author.username,
              reportTarget: CommentReportTarget(comment.id),
              reportLabel: 'Report comment',
              blockLabel: 'Block @${author.username}',
              onBlocked: () => ref
                  .read(postCommentsProvider(comment.postId).notifier)
                  .removeAuthor(author.username),
            ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Delete this comment?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    await runSocialAction(
      context,
      () => ref
          .read(postCommentsProvider(comment.postId).notifier)
          .remove(comment.id),
      failure: 'Could not delete comment',
    );
  }
}
