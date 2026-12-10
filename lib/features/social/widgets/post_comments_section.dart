import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/comment_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_tab_count.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PostCommentsSection extends ConsumerWidget {
  const PostCommentsSection({super.key, required this.postId});

  final String postId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final state = ref.watch(postCommentsProvider(postId));
    final notifier = ref.read(postCommentsProvider(postId).notifier);

    final Widget body;
    if (state.items.isEmpty && state.loading) {
      body = const _CommentsSkeleton();
    } else if (state.items.isEmpty && state.error != null) {
      body = UiFailureInline(error: state.error, onRetry: notifier.load);
    } else if (state.items.isEmpty) {
      body = const UiEmptyState(
        message: 'No comments yet',
        description: 'Start the conversation.',
        icon: FontAwesomeIcons.comment,
        variant: UiEmptyStateVariant.compact,
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < state.items.length; i++) ...[
            if (i > 0) const UiDivider(),
            CommentRow(
              key: ValueKey(state.items[i].id),
              comment: state.items[i],
            ),
          ],
          if (state.hasMore)
            Padding(
              padding: const EdgeInsets.only(top: UiSpace.s2),
              child: UiButton(
                label: 'Load more comments',
                variant: UiButtonVariant.ghost,
                size: UiButtonSize.sm,
                loading: state.loadingMore,
                onPressed: () => runSocialAction(
                  context,
                  notifier.loadMore,
                  failure: 'Could not load comments',
                ),
              ),
            ),
        ],
      );
    }

    return Container(
      key: const ValueKey('post-comments'),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        UiSpace.s4,
        UiSpace.s3_5,
        UiSpace.s4,
        UiSpace.s2,
      ),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
        boxShadow: UiShadow.xs2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s1,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              UiText(
                'Comments',
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.textHeading,
              ),
              if (state.total > 0) UiTabCount(count: state.total),
            ],
          ),
          body,
        ],
      ),
    );
  }
}

class _CommentsSkeleton extends StatelessWidget {
  const _CommentsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 2; i++)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: UiSpace.s3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s3,
              children: [
                UiSkeleton(
                  width: AvatarSize.sm,
                  height: AvatarSize.sm,
                  radius: AvatarSize.sm / 2,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: UiSpace.s1_5,
                    children: [
                      UiSkeleton(width: UiSpace.s32, height: UiSpace.s3),
                      UiSkeleton(height: UiSpace.s3),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
