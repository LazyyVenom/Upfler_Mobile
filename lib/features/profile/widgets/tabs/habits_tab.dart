import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_target_form.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_row.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/utils/profile_habit_link.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_templates_section.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/profile_tab_list.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

List<UserHabit> visibleHabits(PublicProfile profile) => [
  for (final list in profile.userProgress.values) ...list,
];

class HabitsTab extends ConsumerWidget {
  const HabitsTab({super.key, required this.profile, required this.mine});

  final PublicProfile profile;
  final bool mine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!mine) {
      return _HabitList(
        habits: visibleHabits(profile),
        profile: profile,
        mine: false,
      );
    }
    final habits = ref.watch(myHabitsProvider);
    if (habits.isLoading && !habits.hasValue) {
      return const UiSkeletonList(rows: 4);
    }
    if (habits.hasError && !habits.hasValue) {
      return ProfileTabList(
        children: [
          UiFailureInline(
            error: habits.error,
            onRetry: () => ref.invalidate(myHabitsProvider),
          ),
        ],
      );
    }
    return _HabitList(
      habits: habits.value ?? const [],
      profile: profile,
      mine: true,
    );
  }
}

class _HabitList extends StatelessWidget {
  const _HabitList({
    required this.habits,
    required this.profile,
    required this.mine,
  });

  final List<UserHabit> habits;
  final PublicProfile profile;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    return ProfileTabList(
      action: mine && habits.isNotEmpty
          ? ProfileTabAction(
              label: 'New habit',
              onTap: () => context.push(habitTemplatesPath),
            )
          : null,
      children: [
        if (habits.isEmpty)
          ProfileTabEmpty(
            message: 'No habits yet',
            icon: FontAwesomeIcons.seedling,
            actionLabel: mine ? 'Browse templates' : null,
            onAction: mine ? () => context.push(habitTemplatesPath) : null,
          ),
        for (final habit in habits)
          ProfileHabitRow(
            key: ValueKey(habit.templateId),
            habit: habit,
            mine: mine,
            username: profile.username,
          ),
        if (profile.habitTemplates.isNotEmpty)
          ProfileTemplatesSection(
            templates: profile.habitTemplates,
            isOwner: mine,
            username: profile.username,
          ),
      ],
    );
  }
}

class ProfileHabitRow extends StatelessWidget {
  const ProfileHabitRow({
    super.key,
    required this.habit,
    required this.mine,
    required this.username,
  });

  final UserHabit habit;
  final bool mine;
  final String username;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final unit = habit.unitAbbreviation ?? '';
    return UiCard(
      size: UiCardSize.sm,
      onTap: () => context.push(
        tabPath(
          context,
          profileHabitPath(habit.templateId, username: mine ? null : username),
        ),
      ),
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          HabitIcon(name: habit.name, size: UiIconSize.md, color: ui.textMuted),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s1_5,
              children: [
                Row(
                  spacing: UiSpace.s2,
                  children: [
                    Expanded(
                      child: UiText(
                        habit.name,
                        size: UiTextSize.sm,
                        weight: UiWeight.semibold,
                        color: ui.textHeading,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (mine) UiPublishingBadge(type: habit.publishingType),
                    UiStreakBadge(
                      streak: habit.streak,
                      size: UiStreakBadgeSize.xs,
                      period: streakPeriodFor(habit.targetType),
                    ),
                  ],
                ),
                Row(
                  spacing: UiSpace.s2,
                  children: [
                    Expanded(
                      child: UiProgressCapsule(
                        value: habit.value,
                        max: habit.targetValue <= 0 ? 1 : habit.targetValue,
                        size: UiProgressCapsuleSize.sm,
                      ),
                    ),
                    UiText(
                      '${formatAmount(habit.value)} / ${formatAmount(habit.targetValue)} $unit'
                          .trim(),
                      size: UiTextSize.s11,
                      color: ui.textMuted,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (!mine) ProfileHabitAddButton(habit: habit),
        ],
      ),
    );
  }
}

class ProfileHabitAddButton extends ConsumerWidget {
  const ProfileHabitAddButton({super.key, required this.habit});

  final UserHabit habit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mine = ref.watch(myHabitsProvider).value;
    if (mine == null) {
      return const SizedBox.shrink();
    }
    if (mine.any((own) => own.templateId == habit.templateId)) {
      final ui = context.ui;
      return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: UiSpace.s1_5,
        children: [
          FaIcon(FontAwesomeIcons.check, size: UiIconSize.sm, color: ui.accent),
          UiText('Added', size: UiTextSize.xs, color: ui.textMuted),
        ],
      );
    }
    return UiButton(
      label: 'Add',
      semanticLabel: 'Add ${habit.name} to your habits',
      variant: UiButtonVariant.secondary,
      size: UiButtonSize.xs,
      leftIcon: const FaIcon(FontAwesomeIcons.plus, size: UiIconSize.sm),
      onPressed: () => showHabitAddSheet(
        context,
        templateId: habit.templateId,
        name: habit.name,
        unitAbbreviation: habit.unitAbbreviation,
        initial: HabitTargetValues(
          targetValue: habit.targetValue,
          targetType: habit.targetType,
          publishingType: PublishingType.public,
        ),
      ),
    );
  }
}
