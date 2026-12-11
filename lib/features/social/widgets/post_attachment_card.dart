import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/post_attachment.dart';
import 'package:upfler_mobile/features/social/models/post_snapshot.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/utils/text.dart';

class PostAttachmentCard extends StatelessWidget {
  const PostAttachmentCard({
    super.key,
    required this.attachment,
    required this.authorUsername,
    required this.isOwnPost,
  });

  final PostAttachment attachment;
  final String authorUsername;
  final bool isOwnPost;

  String _profilePath(BuildContext context, String tab) =>
      tabPath(context, 'users/$authorUsername?tab=$tab');

  void _openHabit(BuildContext context, String? habitId) {
    if (habitId == null) {
      if (isOwnPost) {
        context.go(todayTabPath('habits'));
      } else {
        context.push(_profilePath(context, 'habits'));
      }
      return;
    }
    final path = isOwnPost
        ? 'habits/$habitId'
        : Uri(
            path: 'habits/$habitId',
            queryParameters: {'user': authorUsername},
          ).toString();
    context.push(tabPath(context, path));
  }

  void _openLearning(BuildContext context) {
    final learningId = attachment.learningId;
    context.push(
      learningId == null
          ? _profilePath(context, 'learnings')
          : tabPath(context, 'learnings/$learningId'),
    );
  }

  void _openTask(BuildContext context) {
    if (isOwnPost) {
      context.go(todayTabPath('tasks'));
    } else {
      context.push(tabPath(context, 'users/$authorUsername'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = attachment.snapshotData;
    return switch (attachment.attachmentType) {
      AttachmentType.habitLog => _HabitLogCard(
        snapshot: snapshot,
        onTap: () =>
            _openHabit(context, snapshot?.habitId ?? snapshot?.templateId),
      ),
      AttachmentType.learning => _LearningCard(
        snapshot: snapshot,
        onTap: () => _openLearning(context),
      ),
      AttachmentType.goal => _GoalCard(
        snapshot: snapshot,
        onTap: () => context.push(_profilePath(context, 'goals')),
      ),
      AttachmentType.task => _TaskCard(
        snapshot: snapshot,
        onTap: () => _openTask(context),
      ),
    };
  }
}

class _HabitLogCard extends StatelessWidget {
  const _HabitLogCard({required this.snapshot, required this.onTap});

  final PostSnapshot? snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final value = snapshot?.loggedValue ?? snapshot?.value ?? 0;
    final target = snapshot?.targetValue ?? 0;
    final isComplete = target > 0 ? value >= target : value > 0;
    final name = nonEmptyText(snapshot?.habitName) ?? 'Habit Log';
    final unit = snapshot?.unit ?? '';
    final streak = snapshot?.streakDays ?? 0;

    final amount = context.text(
      UiTextSize.xs,
      weight: UiWeight.semibold,
      color: ui.text,
    );
    final muted = context.text(UiTextSize.xs, color: ui.textMuted);

    return UiCard(
      size: UiCardSize.sm,
      variant: isComplete ? UiCardVariant.completed : UiCardVariant.standard,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              Flexible(
                child: UiText(
                  name,
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.text,
                  maxLines: 1,
                ),
              ),
              if (streak > 0)
                UiStreakBadge(streak: streak, size: UiStreakBadgeSize.xs),
              const Spacer(),
              if (isComplete)
                FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.xs,
                  color: ui.accent,
                ),
            ],
          ),
          Row(
            spacing: UiSpace.s2_5,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: target > 0 ? value : (value > 0 ? 1 : 0),
                  max: target > 0 ? target : 1,
                  size: UiProgressCapsuleSize.sm,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    if (target > 0) ...[
                      TextSpan(text: formatAmount(value), style: amount),
                      TextSpan(text: '/${formatAmount(target)} $unit'),
                    ] else ...[
                      TextSpan(text: formatAmount(value), style: amount),
                      TextSpan(
                        text:
                            ' ${unit.isNotEmpty ? unit : (value > 0 ? 'logged' : '')}',
                      ),
                    ],
                  ],
                ),
                style: muted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LearningCard extends StatelessWidget {
  const _LearningCard({required this.snapshot, required this.onTap});

  final PostSnapshot? snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final category = nonEmptyText(snapshot?.category);
    final takeaway = nonEmptyText(snapshot?.takeaway);
    return UiCard(
      size: UiCardSize.sm,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s1_5,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              FaIcon(
                FontAwesomeIcons.lightbulb,
                size: UiIconSize.sm,
                color: ui.accent,
              ),
              Expanded(
                child: UiText(
                  nonEmptyText(snapshot?.title) ?? 'Key Principle',
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.text,
                  maxLines: 1,
                ),
              ),
              if (category != null)
                UiBadge(
                  label: '#$category',
                  variant: UiBadgeVariant.neutral,
                  size: UiBadgeSize.xs,
                ),
            ],
          ),
          if (takeaway != null)
            Container(
              padding: const EdgeInsets.only(left: UiSpace.s2_5),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: ui.borderBold, width: UiBorder.thick),
                ),
              ),
              child: ReplayMask(
                child: UiText(
                  '"$takeaway"',
                  size: UiTextSize.xs,
                  leading: UiLeading.normal,
                  italic: true,
                  color: ui.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.snapshot, required this.onTap});

  final PostSnapshot? snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: onTap,
      child: Row(
        spacing: UiSpace.s2,
        children: [
          FaIcon(
            FontAwesomeIcons.trophy,
            size: UiIconSize.sm,
            color: ui.accent,
          ),
          Expanded(
            child: UiText(
              nonEmptyText(snapshot?.title) ?? 'Goal Milestone',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.text,
              maxLines: 1,
            ),
          ),
          const UiBadge(
            label: 'Milestone',
            variant: UiBadgeVariant.accentSubtle,
            size: UiBadgeSize.xs,
          ),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.snapshot, required this.onTap});

  final PostSnapshot? snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: onTap,
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          FaIcon(
            FontAwesomeIcons.squareCheck,
            size: UiIconSize.md,
            color: ui.accent,
          ),
          Expanded(
            child: UiText(
              nonEmptyText(snapshot?.title) ?? 'Completed Task',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.text,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
