import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/models/post_text.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/mention_text_field.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const commentMaxLength = 2000;

class CommentComposer extends ConsumerStatefulWidget {
  const CommentComposer({super.key, required this.postId, this.focusNode});

  final String postId;
  final FocusNode? focusNode;

  @override
  ConsumerState<CommentComposer> createState() => _CommentComposerState();
}

class _CommentComposerState extends ConsumerState<CommentComposer> {
  final _controller = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final content = _controller.text.trim();
    if (_sending || content.isEmpty) return;
    setState(() => _sending = true);
    await runSocialAction(context, () async {
      await ref.read(postCommentsProvider(widget.postId).notifier).add(content);
      if (mounted) _controller.clear();
    }, failure: 'Could not post comment');
    if (mounted) setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isSignedIn = ref.watch(sessionProvider.select((s) => s.isSignedIn));
    return Container(
      padding: const EdgeInsets.fromLTRB(
        UiSpace.s4,
        UiSpace.s2_5,
        UiSpace.s4,
        UiSpace.s2_5,
      ),
      decoration: BoxDecoration(
        color: ui.base,
        border: Border(top: BorderSide(color: ui.border)),
      ),
      child: isSignedIn
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: UiSpace.s2,
              children: [
                Expanded(
                  child: MentionTextField(
                    key: const ValueKey('comment-input'),
                    controller: _controller,
                    focusNode: widget.focusNode,
                    hint: 'Add a comment…',
                    minLines: 1,
                    maxLines: 5,
                    maxLength: commentMaxLength,
                    size: UiInputSize.sm,
                    suggestionsAbove: true,
                    enabled: !_sending,
                  ),
                ),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _controller,
                  builder: (context, value, _) => UiIconButton(
                    key: const ValueKey('comment-send'),
                    icon: const FaIcon(
                      FontAwesomeIcons.solidPaperPlane,
                      size: UiIconSize.sm,
                    ),
                    semanticLabel: 'Post comment',
                    size: UiButtonSize.sm,
                    loading: _sending,
                    onPressed: hasPostText(value.text) ? _send : null,
                  ),
                ),
              ],
            )
          : Row(
              spacing: UiSpace.s2,
              children: [
                Expanded(
                  child: UiText(
                    'Sign in to join the conversation',
                    size: UiTextSize.sm,
                    color: ui.textMuted,
                  ),
                ),
                UiButton(
                  label: 'Sign in to comment',
                  size: UiButtonSize.xs,
                  onPressed: () => goToLogin(context),
                ),
              ],
            ),
    );
  }
}
