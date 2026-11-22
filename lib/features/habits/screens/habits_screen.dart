import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_item.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_create_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_row.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class HabitsScreen extends ConsumerStatefulWidget {
  const HabitsScreen({super.key, this.openCreate = false});

  final bool openCreate;

  @override
  ConsumerState<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends ConsumerState<HabitsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.openCreate) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openCreate());
    }
  }

  Future<void> _openCreate() async {
    await showHabitTemplateCreateSheet(context);
    if (!mounted) {
      return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(todayTabPath('habits'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final habits = ref.watch(myHabitsProvider);
    final all = habits.value ?? const <UserHabit>[];

    return RefreshIndicator(
      color: ui.accent,
      onRefresh: () {
        ref.invalidate(petQuoteProvider);
        return ref.read(myHabitsProvider.notifier).refresh();
      },
      child: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s3,
          UiSpace.s4,
          UiSpace.s8,
        ),
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              UiText(
                'Habits',
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.text,
              ),
              if (all.isNotEmpty)
                UiText(
                  '${all.length}',
                  size: UiTextSize.xs,
                  color: ui.textMuted,
                  tabular: true,
                ),
            ],
          ),
          const SizedBox(height: UiSpace.s2),
          _buildList(context, habits, all),
          const SizedBox(height: UiSpace.s6),
          const StartNewHabitRow(),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AsyncValue<List<UserHabit>> habits,
    List<UserHabit> all,
  ) {
    final ui = context.ui;
    if (habits.hasError) {
      return UiEmptyState(
        message: apiErrorMessage(habits.error!, 'Failed to load habits'),
        messageColor: ui.danger,
        variant: UiEmptyStateVariant.compact,
      );
    }
    if (habits.isLoading && !habits.hasValue) {
      return const UiSkeletonBlock(rows: 4, rowHeight: 72);
    }
    if (all.isEmpty) {
      return const UiEmptyState(
        message: 'No habits yet',
        description: 'Pick a template below to start a routine.',
        icon: FontAwesomeIcons.seedling,
      );
    }
    return Column(
      spacing: UiSpace.s2,
      children: [
        for (final habit in all)
          HabitItem(key: ValueKey(habit.templateId), habit: habit),
      ],
    );
  }
}
