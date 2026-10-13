import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_item.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_stories_tray.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_create_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habits_section_card.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_section.dart';
import 'package:upfler_mobile/features/habits/widgets/your_habit_templates_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

enum _HabitFilter { all, daily, weekly, monthly }

class HabitsScreen extends ConsumerStatefulWidget {
  const HabitsScreen({super.key, this.openCreate = false});

  final bool openCreate;

  @override
  ConsumerState<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends ConsumerState<HabitsScreen> {
  _HabitFilter _filter = _HabitFilter.all;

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
      context.go('/habits');
    }
  }

  bool _matches(UserHabit habit, _HabitFilter filter) {
    return switch (filter) {
      _HabitFilter.all => true,
      _HabitFilter.daily => habit.targetType == TargetType.daily,
      _HabitFilter.weekly => habit.targetType == TargetType.weekly,
      _HabitFilter.monthly => habit.targetType == TargetType.monthly,
    };
  }

  String _emptyText(_HabitFilter filter) {
    return switch (filter) {
      _HabitFilter.all => 'No habits found',
      _HabitFilter.daily => 'No daily habits found',
      _HabitFilter.weekly => 'No weekly habits found',
      _HabitFilter.monthly => 'No monthly habits found',
    };
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final habits = ref.watch(myHabitsProvider);
    final all = habits.value ?? const <UserHabit>[];
    final filtered = [
      for (final h in all)
        if (_matches(h, _filter)) h,
    ];
    final count = all.length;

    int countFor(_HabitFilter filter) =>
        all.where((h) => _matches(h, filter)).length;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: () => ref.read(myHabitsProvider.notifier).refresh(),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              Text(
                '$count Active ${count == 1 ? 'Habit' : 'Habits'}',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textMuted,
                ),
              ),
              const SizedBox(height: 12),
              if (all.isNotEmpty) ...[
                HabitStoriesTray(
                  habits: all,
                  onLogHabit: (habit) {
                    if (_filter != _HabitFilter.all &&
                        !_matches(habit, _filter)) {
                      setState(() => _filter = _HabitFilter.all);
                    }
                    showHabitLogSheet(context, habit);
                  },
                ),
                const SizedBox(height: 8),
              ],
              UiTabs(
                variant: UiTabsVariant.underline,
                selectedIndex: _HabitFilter.values.indexOf(_filter),
                onChanged: (index) =>
                    setState(() => _filter = _HabitFilter.values[index]),
                tabs: [
                  UiTab(label: 'All', count: countFor(_HabitFilter.all)),
                  UiTab(label: 'Daily', count: countFor(_HabitFilter.daily)),
                  UiTab(label: 'Weekly', count: countFor(_HabitFilter.weekly)),
                  UiTab(
                    label: 'Monthly',
                    count: countFor(_HabitFilter.monthly),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildList(context, habits, filtered),
              const SizedBox(height: 16),
              const HabitsSectionCard(
                heading: 'Start New Habit',
                child: StartNewHabitSection(),
              ),
              const SizedBox(height: 12),
              const HabitsSectionCard(
                heading: 'Your Templates',
                child: YourHabitTemplatesSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AsyncValue<List<UserHabit>> habits,
    List<UserHabit> filtered,
  ) {
    final ui = context.ui;
    if (habits.hasError) {
      return Text(
        apiErrorMessage(habits.error!, 'Failed to load habits'),
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.danger,
        ),
      );
    }
    if (habits.isLoading && !habits.hasValue) {
      return Text(
        'Loading progress...',
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.textMuted,
        ),
      );
    }
    if (filtered.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: ui.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          spacing: 6,
          children: [
            Text(
              _emptyText(_filter),
              style: uiTextStyle(
                context,
                fontSize: 13,
                lineHeight: 18,
                color: ui.text,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Choose a template below to start tracking this routine.',
              textAlign: TextAlign.center,
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
      );
    }
    return Column(
      spacing: 8,
      children: [
        for (final habit in filtered)
          HabitItem(key: ValueKey(habit.templateId), habit: habit),
      ],
    );
  }
}
