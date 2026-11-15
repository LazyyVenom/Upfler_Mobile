import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/features/goals/widgets/goal_sheet.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/profile_tab_list.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class GoalsTab extends StatelessWidget {
  const GoalsTab({super.key, required this.profile, required this.mine});

  final PublicProfile profile;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    if (mine) return const _MyGoals();
    final goals = [for (final list in profile.goals.values) ...list];
    return ProfileTabList(
      children: [
        if (goals.isEmpty)
          const ProfileTabEmpty(
            message: 'No goals yet',
            description: 'Goals they set will show up here.',
            icon: FontAwesomeIcons.bullseye,
          ),
        for (final goal in goals)
          UiListRow(
            key: ValueKey(goal.id),
            title: goal.title,
            leading: const _GoalIcon(),
          ),
      ],
    );
  }
}

class _MyGoals extends ConsumerStatefulWidget {
  const _MyGoals();

  @override
  ConsumerState<_MyGoals> createState() => _MyGoalsState();
}

class _MyGoalsState extends ConsumerState<_MyGoals> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(goalsProvider.notifier).fetch();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(goalsProvider);
    final goals = state.goals;
    if (state.loading && goals.isEmpty) {
      return const UiSkeletonList(rows: 3);
    }
    return ProfileTabList(
      action: goals.isEmpty
          ? null
          : ProfileTabAction(
              label: 'New goal',
              onTap: () => showGoalSheet(context),
            ),
      children: [
        if (state.error != null && goals.isEmpty)
          UiEmptyState(
            message: state.error!,
            variant: UiEmptyStateVariant.compact,
            actionLabel: 'Retry',
            onAction: () => ref.read(goalsProvider.notifier).fetch(),
          )
        else if (goals.isEmpty)
          ProfileTabEmpty(
            message: 'No goals yet',
            description: 'Set a goal to give your habits a direction.',
            icon: FontAwesomeIcons.bullseye,
            actionLabel: 'Add goal',
            onAction: () => showGoalSheet(context),
          ),
        for (final goal in goals)
          UiListRow(
            key: ValueKey(goal.id),
            title: goal.title,
            subtitle: (goal.description ?? '').isEmpty
                ? null
                : goal.description,
            leading: const _GoalIcon(),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: UiSpace.s1,
              children: [
                UiPublishingBadge(type: goal.publishingType),
                FaIcon(
                  FontAwesomeIcons.chevronRight,
                  size: UiIconSize.xs,
                  color: ui.textFaded,
                ),
              ],
            ),
            onTap: () => showGoalSheet(context, goal: goal),
          ),
      ],
    );
  }
}

class _GoalIcon extends StatelessWidget {
  const _GoalIcon();

  @override
  Widget build(BuildContext context) {
    return FaIcon(
      FontAwesomeIcons.bullseye,
      size: UiIconSize.md,
      color: context.ui.textMuted,
    );
  }
}
