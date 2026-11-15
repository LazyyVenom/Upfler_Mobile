import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/learnings/models/learning_detail.dart';
import 'package:upfler_mobile/features/learnings/providers/learning_detail_provider.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_form_sheet.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class LearningDetailScreen extends ConsumerWidget {
  const LearningDetailScreen({super.key, required this.learningId});

  final String learningId;

  void _goBack(BuildContext context, bool isSignedIn) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(isSignedIn ? feedPath : '/');
    }
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    LearningDetail item,
  ) async {
    await showLearningFormSheet(context, editItem: item.toLearning());
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    LearningDetail item,
  ) async {
    final learnings = ref.read(learningsProvider.notifier);
    final confirmed = await showUiConfirm(
      context,
      title: 'Delete "${item.title}"?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await learnings.remove(item.id);
      if (context.mounted) _goBack(context, true);
    } on Object catch (error) {
      if (!context.mounted) return;
      UiToast.of(context)
          .push(text: apiErrorMessage(error, 'Could not delete learning'));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final isSignedIn = ref.watch(sessionProvider.select((s) => s.isSignedIn));
    final detail = ref.watch(learningDetailProvider(learningId));
    final item = detail.value;

    return UiPage(
      appBar: UiAppBar(
        title: 'Learning',
        actions: [
          if (item != null)
            UiCopyAction(
              text: learningShareUrl(item.id),
              errorText: 'Could not copy link',
              builder: (context, copied, copy) => UiIconAction(
                icon: copied ? FontAwesomeIcons.check : FontAwesomeIcons.link,
                color: copied ? ui.success : null,
                semanticLabel: copied ? 'Link copied' : 'Copy link',
                onTap: copy,
              ),
            ),
          if (item != null && item.isOwner) ...[
            UiIconAction(
              icon: FontAwesomeIcons.penToSquare,
              semanticLabel: 'Edit learning',
              onTap: () => _edit(context, ref, item),
            ),
            UiIconAction(
              icon: FontAwesomeIcons.trash,
              semanticLabel: 'Delete learning',
              onTap: () => _delete(context, ref, item),
            ),
          ],
          if (!isSignedIn) ...[
            UiButton(
              label: 'Log In',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              onPressed: () => goToLogin(context),
            ),
            const SizedBox(width: UiSpace.s2),
            UiButton(
              label: 'Join',
              size: UiButtonSize.xs,
              onPressed: () => context.go('/signup'),
            ),
            const SizedBox(width: UiSpace.s2),
          ],
        ],
      ),
      onRefresh: () => ref
          .refresh(learningDetailProvider(learningId).future)
          .then<void>((_) {}, onError: (_) {}),
      body: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s2,
          UiSpace.s4,
          UiSpace.s8,
        ),
        children: [
          if (item != null)
            _LearningDetailCard(item: item)
          else if (detail.hasError)
            statusOf(detail.error!) == 404
                ? UiEmptyState(
                    message: 'This learning is not available',
                    description: 'It may have been deleted or made private.',
                    icon: FontAwesomeIcons.lightbulb,
                    actionLabel: isSignedIn ? 'Go back' : 'Go to UpFler',
                    onAction: () => _goBack(context, isSignedIn),
                  )
                : UiEmptyState(
                    message: apiErrorMessage(
                      detail.error!,
                      'Could not load learning',
                    ),
                    messageColor: ui.danger,
                    actionLabel: 'Retry',
                    onAction: () =>
                        ref.invalidate(learningDetailProvider(learningId)),
                  )
          else
            const UiSkeletonPost(),
        ],
      ),
    );
  }
}

class _LearningDetailCard extends ConsumerWidget {
  const _LearningDetailCard({required this.item});

  final LearningDetail item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final author = item.author;
    final authorPath = tabPath(context, 'users/${author.username}');
    final category = item.category;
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
            spacing: UiSpace.s3,
            children: [
              UserAvatar(
                src: author.avatarUrl,
                name: author.name,
                username: author.username,
                size: 36,
                onTap: () => context.push(authorPath),
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => context.push(authorPath),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UiText(
                        author.name,
                        size: UiTextSize.sm,
                        weight: UiWeight.semibold,
                        color: ui.text,
                        maxLines: 1,
                      ),
                      UiText(
                        '@${author.username}',
                        size: UiTextSize.xs,
                        color: ui.textMuted,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ),
              if (item.isOwner) UiPublishingBadge(type: item.publishingType),
            ],
          ),
          Wrap(
            spacing: UiSpace.s2,
            runSpacing: UiSpace.s1,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FaIcon(
                FontAwesomeIcons.lightbulb,
                size: UiIconSize.sm,
                color: ui.accent,
              ),
              if (category != null && category.isNotEmpty)
                UiBadge(label: '#$category', size: UiBadgeSize.xs),
            ],
          ),
          UiText(
            item.title,
            size: UiTextSize.lg,
            weight: UiWeight.semibold,
            color: ui.textHeading,
          ),
          Container(
            padding: const EdgeInsets.only(left: UiSpace.s3),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: ui.borderBold, width: UiBorder.thick),
              ),
            ),
            child: ReplayMask(
              child: UiText(
                '"${item.takeaway}"',
                size: UiTextSize.sm,
                leading: UiLeading.normal,
                italic: true,
                color: ui.textSecondary,
              ),
            ),
          ),
          UiText(
            'Saved ${DateFormat('MMM d, y').format(inTimeZone(item.createdAt, timeZone))}',
            size: UiTextSize.s11,
            color: ui.textFaded,
          ),
        ],
      ),
    );
  }
}
