import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/post_attachment.dart';
import 'package:upfler_mobile/features/social/models/post_snapshot.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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

    final amount = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: ui.text,
    );
    final muted = uiTextStyle(
      context,
      fontSize: 12,
      lineHeight: 16,
      color: ui.textMuted,
    );

    return UiCard(
      size: UiCardSize.sm,
      variant: isComplete ? UiCardVariant.completed : UiCardVariant.standard,
      onTap: () => _open(context, habitId == null ? '/habits' : '/h/$habitId'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              Flexible(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (streak > 0) _StreakTag(days: streak),
              const Spacer(),
              if (isComplete)
                FaIcon(FontAwesomeIcons.check, size: 10, color: ui.accent),
            ],
          ),
          Row(
            spacing: 10,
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
        spacing: 6,
        children: [
          Row(
            spacing: 8,
            children: [
              FaIcon(FontAwesomeIcons.lightbulb, size: 12, color: ui.accent),
              Expanded(
                child: Text(
                  _nonEmpty(snapshot?.title) ?? 'Key Principle',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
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
            padding: const EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: ui.borderBold, width: 2)),
            ),
            child: Text(
              '"${snapshot?.takeaway ?? ''}"',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 18,
                color: ui.textSecondary,
              ).copyWith(fontStyle: FontStyle.italic),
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
        spacing: 8,
        children: [
          FaIcon(FontAwesomeIcons.trophy, size: 12, color: ui.accent),
          Expanded(
            child: Text(
              _nonEmpty(snapshot?.title) ?? 'Goal Milestone',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w600,
              ),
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
        spacing: 10,
        children: [
          FaIcon(FontAwesomeIcons.squareCheck, size: 13, color: ui.accent),
          Expanded(
            child: Text(
              _nonEmpty(snapshot?.title) ?? 'Completed Task',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w600,
              ),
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
      spacing: 3,
      children: [
        FaIcon(FontAwesomeIcons.fire, size: 10, color: ui.warning),
        Text(
          '$days',
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: ui.warning,
            fontWeight: FontWeight.w600,
          ),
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
