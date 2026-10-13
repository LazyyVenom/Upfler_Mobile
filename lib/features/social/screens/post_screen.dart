import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/social/widgets/more_from_user.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class PostScreen extends ConsumerStatefulWidget {
  const PostScreen({super.key, required this.postId});

  final String postId;

  @override
  ConsumerState<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends ConsumerState<PostScreen> {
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
      context.go(isSignedIn ? '/home' : '/');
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
    final fallback = isSignedIn ? '/home' : '/';

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                spacing: 8,
                children: [
                  UiPressable(
                    onTap: () => _goBack(isSignedIn),
                    builder: (context, pressed) => Padding(
                      padding: const EdgeInsets.all(10),
                      child: FaIcon(
                        FontAwesomeIcons.arrowLeft,
                        size: 14,
                        color: pressed ? ui.text : ui.textMuted,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Post',
                      style: uiTextStyle(
                        context,
                        fontSize: 16,
                        lineHeight: 22,
                        color: ui.textHeading,
                        fontWeight: FontWeight.w700,
                      ),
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
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                children: [
                  if (post != null) ...[
                    FeedPostCard(
                      key: ValueKey(post.id),
                      post: post,
                      isDetail: true,
                      onDeleted: () => context.go(fallback),
                    ),
                    const SizedBox(height: 16),
                    MoreFromUser(
                      username: post.author.username,
                      postId: post.id,
                    ),
                  ] else if (state.currentPostError != null)
                    _UnavailablePost(
                      isSignedIn: isSignedIn,
                      onAction: () => context.go(fallback),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: Text(
                          'Loading...',
                          style: uiTextStyle(
                            context,
                            fontSize: 12,
                            lineHeight: 16,
                            color: ui.textMuted,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnavailablePost extends StatelessWidget {
  const _UnavailablePost({required this.isSignedIn, required this.onAction});

  final bool isSignedIn;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Text(
            'This post is not available',
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 14,
              lineHeight: 20,
              color: ui.textHeading,
              fontWeight: FontWeight.w600,
            ),
          ),
          UiButton(
            label: isSignedIn ? 'Go home' : 'Go to UpFler',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.xs,
            onPressed: onAction,
          ),
        ],
      ),
    );
  }
}
