import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/comment_composer.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/social/widgets/more_from_user.dart';
import 'package:upfler_mobile/features/social/widgets/post_comments_section.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class PostScreen extends ConsumerStatefulWidget {
  const PostScreen({super.key, required this.postId});

  final String postId;

  @override
  ConsumerState<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends ConsumerState<PostScreen> {
  final _commentFocus = FocusNode();

  @override
  void dispose() {
    _commentFocus.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  @override
  void didUpdateWidget(PostScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.postId != widget.postId) _fetch();
  }

  void _fetch() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(socialFeedProvider.notifier).fetchPost(widget.postId);
      }
    });
  }

  void _goBack(bool isSignedIn) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(isSignedIn ? '/feed' : '/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isSignedIn = ref.watch(sessionProvider.select((s) => s.isSignedIn));
    final state = ref.watch(socialFeedProvider);
    final post = state.currentPost?.id == widget.postId
        ? state.currentPost
        : null;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                UiSpace.s3,
                UiSpace.s2,
                UiSpace.s3,
                UiSpace.s2,
              ),
              child: Row(
                spacing: UiSpace.s2,
                children: [
                  UiIconButton(
                    icon: const FaIcon(
                      FontAwesomeIcons.arrowLeft,
                      size: UiIconSize.md,
                    ),
                    semanticLabel: 'Back',
                    variant: UiButtonVariant.ghost,
                    size: UiButtonSize.xs,
                    onPressed: () => _goBack(isSignedIn),
                  ),
                  Expanded(
                    child: UiText(
                      'Post',
                      size: UiTextSize.base,
                      weight: UiWeight.bold,
                      color: ui.textHeading,
                    ),
                  ),
                  if (!isSignedIn) ...[
                    UiButton(
                      label: 'Log In',
                      variant: UiButtonVariant.ghost,
                      size: UiButtonSize.xs,
                      onPressed: () => goToLogin(context),
                    ),
                    UiButton(
                      label: 'Join',
                      size: UiButtonSize.xs,
                      onPressed: () => context.go('/signup'),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(
                  UiSpace.s4,
                  UiSpace.s1,
                  UiSpace.s4,
                  UiSpace.s6,
                ),
                children: [
                  if (post != null) ...[
                    FeedPostCard(
                      key: ValueKey(post.id),
                      post: post,
                      isDetail: true,
                      onRemoved: () => _goBack(isSignedIn),
                      onCommentTap: isSignedIn
                          ? _commentFocus.requestFocus
                          : () => goToLogin(context),
                    ),
                    const SizedBox(height: UiSpace.s4),
                    PostCommentsSection(postId: post.id),
                    const SizedBox(height: UiSpace.s4),
                    MoreFromUser(
                      username: post.author.username,
                      postId: post.id,
                    ),
                  ] else if (_unavailable(state.currentPostError))
                    _UnavailablePost(
                      isSignedIn: isSignedIn,
                      onAction: () => _goBack(isSignedIn),
                    )
                  else if (state.currentPostError != null)
                    UiFailureInline(
                      error: state.currentPostError,
                      onRetry: _fetch,
                    )
                  else
                    const UiSkeletonPost(),
                ],
              ),
            ),
            if (post != null)
              CommentComposer(postId: post.id, focusNode: _commentFocus),
          ],
        ),
      ),
    );
  }
}

bool _unavailable(Object? error) {
  if (error == null) return false;
  final status = statusOf(error);
  return status == 403 || status == 404;
}

class _UnavailablePost extends StatelessWidget {
  const _UnavailablePost({required this.isSignedIn, required this.onAction});

  final bool isSignedIn;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return UiEmptyState(
      message: 'This post is not available',
      description: 'It may have been deleted or made private.',
      icon: FontAwesomeIcons.eyeSlash,
      actionLabel: isSignedIn ? 'Go home' : 'Go to UpFler',
      onAction: onAction,
    );
  }
}
