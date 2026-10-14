import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/post_attachment.dart';
import 'package:upfler_mobile/features/social/models/post_snapshot.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PostAttachmentCard extends StatelessWidget {
  const PostAttachmentCard({super.key, required this.attachment});

  final PostAttachment attachment;

  @override
  Widget build(BuildContext context) {
    final snapshot = attachment.snapshotData;
    return switch (attachment.attachmentType) {
      AttachmentType.habitLog => _HabitLogCard(snapshot: snapshot),
      AttachmentType.learning => _LearningCard(snapshot: snapshot),
      AttachmentType.goal => _GoalCard(snapshot: snapshot),
      AttachmentType.task => _TaskCard(snapshot: snapshot),
    };
  }
}

class _HabitLogCard extends StatelessWidget {
  const _HabitLogCard({required this.snapshot});

  final PostSnapshot? snapshot;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final value = snapshot?.loggedValue ?? snapshot?.value ?? 0;
    final target = snapshot?.targetValue ?? 0;
    final isComplete = target > 0 ? value >= target : value > 0;
    final habitId = snapshot?.habitId ?? snapshot?.templateId;
    final name = _nonEmpty(snapshot?.habitName) ?? 'Habit Log';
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
      onTap: () => _open(context, habitId == null ? '/habits' : '/h/$habitId'),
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
              if (streak > 0) _StreakTag(days: streak),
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
  const _LearningCard({required this.snapshot});

  final PostSnapshot? snapshot;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final category = _nonEmpty(snapshot?.category);
    return UiCard(
      size: UiCardSize.sm,
      onTap: () => _open(context, '/learnings'),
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
                  _nonEmpty(snapshot?.title) ?? 'Key Principle',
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
          Container(
            padding: const EdgeInsets.only(left: UiSpace.s2_5),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: ui.borderBold, width: UiBorder.thick),
              ),
            ),
            child: UiText(
              '"${snapshot?.takeaway ?? ''}"',
              size: UiTextSize.xs,
              leading: UiLeading.normal,
              italic: true,
              color: ui.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.snapshot});

  final PostSnapshot? snapshot;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: () => _open(context, '/you'),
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
              _nonEmpty(snapshot?.title) ?? 'Goal Milestone',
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
  const _TaskCard({required this.snapshot});

  final PostSnapshot? snapshot;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: () => _open(context, '/tasks'),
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
              _nonEmpty(snapshot?.title) ?? 'Completed Task',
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

class _StreakTag extends StatelessWidget {
  const _StreakTag({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: UiSpace.s1,
      children: [
        FaIcon(FontAwesomeIcons.fire, size: UiIconSize.xs, color: ui.warning),
        UiText(
          '$days',
          size: UiTextSize.s11,
          weight: UiWeight.semibold,
          color: ui.warning,
        ),
      ],
    );
  }
}

String? _nonEmpty(String? value) =>
    value == null || value.isEmpty ? null : value;

void _open(BuildContext context, String path) {
  if (path.startsWith('/h/')) {
    context.push(path);
  } else {
    context.go(path);
  }
}
