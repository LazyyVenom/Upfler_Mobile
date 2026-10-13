import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/features/goals/widgets/goal_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';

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
      body = Text(
        'Loading goals...',
        style: TextStyle(fontSize: 12, color: ui.textFaded),
      );
    } else if (state.error != null) {
      body = Text(
        state.error!,
        style: TextStyle(fontSize: 12, color: ui.danger),
      );
    } else if (goals.isEmpty) {
      body = DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface.withValues(alpha: 0.6),
          border: Border.all(color: ui.border.withValues(alpha: 0.7)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            spacing: 8,
            children: [
              FaIcon(FontAwesomeIcons.trophy, size: 11, color: ui.accent),
              Text(
                'No long-term goals set',
                style: TextStyle(fontSize: 12, color: ui.textMuted),
              ),
            ],
          ),
        ),
      );
    } else {
      body = Column(
        spacing: 6,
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
              padding: const EdgeInsets.all(4),
              child: FaIcon(
                FontAwesomeIcons.plus,
                size: 11,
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
        spacing: 6,
        children: [
          Row(
            spacing: 6,
            children: [
              Expanded(
                child: UiPressable(
                  onTap: hasDetails
                      ? () => setState(() => _expanded = !_expanded)
                      : null,
                  builder: (context, pressed) => Row(
                    spacing: 10,
                    children: [
                      FaIcon(
                        FontAwesomeIcons.trophy,
                        size: 12,
                        color: ui.accent,
                      ),
                      Flexible(
                        child: Text(
                          goal.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ui.text,
                          ),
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
                    padding: const EdgeInsets.all(4),
                    child: FaIcon(
                      FontAwesomeIcons.penToSquare,
                      size: 11,
                      color: ui.textMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.only(left: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  if ((goal.description ?? '').isNotEmpty)
                    Text(
                      goal.description!,
                      style: TextStyle(fontSize: 12, color: ui.textSecondary),
                    ),
                  if ((goal.quote ?? '').isNotEmpty)
                    Text(
                      '"${goal.quote}"',
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: ui.textMuted,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
