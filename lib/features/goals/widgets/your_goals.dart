import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/features/goals/widgets/goal_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class YourGoals extends ConsumerStatefulWidget {
  const YourGoals({super.key});

  @override
  ConsumerState<YourGoals> createState() => _YourGoalsState();
}

class _YourGoalsState extends ConsumerState<YourGoals> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(goalsProvider.notifier).fetch();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(goalsProvider);
    final goals = state.goals;

    final Widget body;
    if (state.loading) {
      body = const UiSkeletonBlock(rows: 2, rowHeight: 72);
    } else if (state.error != null) {
      body = UiText(state.error!, size: UiTextSize.xs, color: ui.danger);
    } else if (goals.isEmpty) {
      body = DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface.withValues(alpha: 0.6),
          border: Border.all(color: ui.border.withValues(alpha: 0.7)),
          borderRadius: UiRadius.brXl,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s3,
            vertical: UiSpace.s2,
          ),
          child: Row(
            spacing: UiSpace.s2,
            children: [
              FaIcon(
                FontAwesomeIcons.trophy,
                size: UiIconSize.xs,
                color: ui.accent,
              ),
              UiText(
                'No long-term goals set',
                size: UiTextSize.xs,
                color: ui.textMuted,
              ),
            ],
          ),
        ),
      );
    } else {
      body = Column(
        spacing: UiSpace.s1_5,
        children: [
          for (final goal in goals)
            _GoalRow(
              key: ValueKey(goal.id),
              goal: goal,
              onEdit: () => showGoalSheet(context, goal: goal),
            ),
        ],
      );
    }

    return UiSectionCard(
      heading: 'Goals You Mentioned',
      count: goals.isEmpty ? null : '${goals.length}',
      actions: [
        Tooltip(
          message: 'Add goal',
          child: UiPressable(
            onTap: () => showGoalSheet(context),
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(UiSpace.s1),
              child: FaIcon(
                FontAwesomeIcons.plus,
                size: UiIconSize.xs,
                color: ui.textMuted,
              ),
            ),
          ),
        ),
      ],
      child: body,
    );
  }
}

class _GoalRow extends StatefulWidget {
  const _GoalRow({super.key, required this.goal, required this.onEdit});

  final Goal goal;
  final VoidCallback onEdit;

  @override
  State<_GoalRow> createState() => _GoalRowState();
}

class _GoalRowState extends State<_GoalRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final goal = widget.goal;
    final hasDetails =
        (goal.description ?? '').isNotEmpty || (goal.quote ?? '').isNotEmpty;

    return UiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s1_5,
        children: [
          Row(
            spacing: UiSpace.s1_5,
            children: [
              Expanded(
                child: UiPressable(
                  onTap: hasDetails
                      ? () => setState(() => _expanded = !_expanded)
                      : null,
                  builder: (context, pressed) => Row(
                    spacing: UiSpace.s2_5,
                    children: [
                      FaIcon(
                        FontAwesomeIcons.trophy,
                        size: UiIconSize.sm,
                        color: ui.accent,
                      ),
                      Flexible(
                        child: UiText(
                          goal.title,
                          size: UiTextSize.xs,
                          weight: UiWeight.semibold,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              UiPublishingBadge(type: goal.publishingType),
              Tooltip(
                message: 'Edit goal',
                child: UiPressable(
                  onTap: widget.onEdit,
                  builder: (context, pressed) => Padding(
                    padding: const EdgeInsets.all(UiSpace.s1),
                    child: FaIcon(
                      FontAwesomeIcons.penToSquare,
                      size: UiIconSize.xs,
                      color: ui.textMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.only(
                left: UiSpace.s2_5 + UiIconSize.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: UiSpace.s1,
                children: [
                  if ((goal.description ?? '').isNotEmpty)
                    UiText(
                      goal.description!,
                      size: UiTextSize.xs,
                      color: ui.textSecondary,
                    ),
                  if ((goal.quote ?? '').isNotEmpty)
                    UiText(
                      '"${goal.quote}"',
                      size: UiTextSize.xs,
                      italic: true,
                      color: ui.textMuted,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
